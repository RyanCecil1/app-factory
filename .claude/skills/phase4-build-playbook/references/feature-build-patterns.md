# Feature Build Patterns Reference

Use this file when building each feature in Sub-Phase 4.2.
Every feature follows the same four-layer pattern.
Read the relevant section for the type of feature being built.

---

## The Four-Layer Pattern (apply to every feature)

Every feature generates files in this order:
1. **DB Layer** — migration SQL (if table not already migrated)
2. **Service Layer** — pure TypeScript business logic functions
3. **API Layer** — Next.js route handler(s)
4. **UI Layer** — React component(s) + page(s)

Each layer has its own test file (see test-patterns.md).

---

## Layer 1: DB Migration

Only generate if the table doesn't exist in 00001_initial_schema.sql.
Name: `supabase/migrations/000[N]_add_[feature].sql`

Pattern:
```sql
-- Migration: add_[feature]
-- Depends on: 00001_initial_schema

-- Table
CREATE TABLE IF NOT EXISTS [table_name] (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  -- columns derived from erd.mmd
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

-- RLS (derived from security.md)
ALTER TABLE [table_name] ENABLE ROW LEVEL SECURITY;

CREATE POLICY "[table_name]_select_policy"
  ON [table_name] FOR SELECT
  USING ([condition from security.md]);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_[table]_[column]
  ON [table_name]([column]);
```

---

## Layer 2: Service Layer

File: `src/services/[feature].service.ts`

Pattern:
```typescript
import { createClient } from '@/lib/supabase/server'
import type { Database } from '@/types/database.types'

// Types — derive from database.types.ts
type [Entity] = Database['public']['Tables']['[table]']['Row']
type Create[Entity]Input = Database['public']['Tables']['[table]']['Insert']
type Update[Entity]Input = Database['public']['Tables']['[table]']['Update']

/**
 * [Description of what this function does]
 */
export async function get[Entity]ById(id: string): Promise<[Entity] | null> {
  const supabase = await createClient()
  const { data, error } = await supabase
    .from('[table]')
    .select('*')
    .eq('id', id)
    .single()

  if (error) {
    if (error.code === 'PGRST116') return null // not found
    throw new Error(`Failed to get [entity]: ${error.message}`)
  }
  return data
}

export async function list[Entity]s(filters?: {
  // derive filter params from openapi.yaml query parameters
}): Promise<[Entity][]> {
  const supabase = await createClient()
  let query = supabase.from('[table]').select('*')

  // Apply filters derived from openapi.yaml
  if (filters?.[param]) query = query.eq('[column]', filters.[param])

  const { data, error } = await query
  if (error) throw new Error(`Failed to list [entity]s: ${error.message}`)
  return data ?? []
}

export async function create[Entity](input: Create[Entity]Input): Promise<[Entity]> {
  const supabase = await createClient()
  const { data, error } = await supabase
    .from('[table]')
    .insert(input)
    .select()
    .single()

  if (error) throw new Error(`Failed to create [entity]: ${error.message}`)
  return data
}

// Add update and delete only if those endpoints exist in openapi.yaml
```

Rules for service layer:
- Pure functions — no HTTP concerns, no request/response objects
- All DB calls go through the server Supabase client (never browser client)
- Throw descriptive errors — let the API layer handle HTTP status codes
- Never put auth checks here — auth is handled by middleware + RLS
- Never bypass RLS with service role key unless specifically required

---

## Layer 3: API Route Layer

File: `src/app/api/[feature]/route.ts`
File: `src/app/api/[feature]/[id]/route.ts` (for detail/update/delete)

Pattern — List + Create:
```typescript
import { NextRequest, NextResponse } from 'next/server'
import { createClient } from '@/lib/supabase/server'
import { list[Entity]s, create[Entity] } from '@/services/[feature].service'
import { create[Entity]Schema } from '@/lib/validations/[feature]'
import { z } from 'zod'

export async function GET(request: NextRequest) {
  try {
    const supabase = await createClient()
    const { data: { user }, error: authError } = await supabase.auth.getUser()

    if (authError || !user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 })
    }

    // Parse query params — derive from openapi.yaml parameters
    const { searchParams } = new URL(request.url)
    const filters = {
      // map searchParams to filter object
    }

    const items = await list[Entity]s(filters)
    return NextResponse.json({ data: items })
  } catch (error) {
    console.error('[GET /api/[feature]]', error)
    return NextResponse.json(
      { error: 'Internal server error' },
      { status: 500 }
    )
  }
}

export async function POST(request: NextRequest) {
  try {
    const supabase = await createClient()
    const { data: { user }, error: authError } = await supabase.auth.getUser()

    if (authError || !user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 })
    }

    const body = await request.json()
    const parsed = create[Entity]Schema.safeParse(body)

    if (!parsed.success) {
      return NextResponse.json(
        { error: 'Validation failed', details: parsed.error.flatten() },
        { status: 400 }
      )
    }

    const item = await create[Entity]({ ...parsed.data, owner_id: user.id })
    return NextResponse.json({ data: item }, { status: 201 })
  } catch (error) {
    console.error('[POST /api/[feature]]', error)
    return NextResponse.json(
      { error: 'Internal server error' },
      { status: 500 }
    )
  }
}
```

Pattern — Detail + Update + Delete:
```typescript
import { NextRequest, NextResponse } from 'next/server'
import { createClient } from '@/lib/supabase/server'
import {
  get[Entity]ById,
  update[Entity],
  delete[Entity]
} from '@/services/[feature].service'

type Params = { params: Promise<{ id: string }> }

export async function GET(_request: NextRequest, { params }: Params) {
  try {
    const supabase = await createClient()
    const { data: { user }, error: authError } = await supabase.auth.getUser()
    if (authError || !user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 })
    }

    const { id } = await params
    const item = await get[Entity]ById(id)

    if (!item) {
      return NextResponse.json({ error: 'Not found' }, { status: 404 })
    }

    return NextResponse.json({ data: item })
  } catch (error) {
    console.error('[GET /api/[feature]/[id]]', error)
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 })
  }
}
// Add PATCH and DELETE following same pattern
```

Rules for API layer:
- Auth check is ALWAYS first — before any other logic
- Validate input with zod before touching the service
- Never return raw DB errors to the client
- Log errors server-side with console.error (Sentry picks these up)
- Map service errors to appropriate HTTP status codes

---

## Layer 4: UI Layer

### Validation Schema
File: `src/lib/validations/[feature].ts`
```typescript
import { z } from 'zod'

export const create[Entity]Schema = z.object({
  // fields derived from openapi.yaml requestBody schema
})

export const update[Entity]Schema = create[Entity]Schema.partial()

export type Create[Entity]Input = z.infer<typeof create[Entity]Schema>
export type Update[Entity]Input = z.infer<typeof update[Entity]Schema>
```

### Custom Hook (TanStack Query)
File: `src/hooks/use-[feature].ts`
```typescript
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query'
import type { Create[Entity]Input } from '@/lib/validations/[feature]'

const QUERY_KEY = '[feature]' as const

async function fetch[Entity]s(filters?: Record<string, string>) {
  const params = new URLSearchParams(filters)
  const res = await fetch(`/api/[feature]?${params}`)
  if (!res.ok) throw new Error('Failed to fetch [entity]s')
  return res.json()
}

export function use[Entity]s(filters?: Record<string, string>) {
  return useQuery({
    queryKey: [QUERY_KEY, filters],
    queryFn: () => fetch[Entity]s(filters),
  })
}

export function useCreate[Entity]() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: async (input: Create[Entity]Input) => {
      const res = await fetch('/api/[feature]', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(input),
      })
      if (!res.ok) throw new Error('Failed to create [entity]')
      return res.json()
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: [QUERY_KEY] })
    },
  })
}
```

### List Component
File: `src/components/[feature]/[entity]-list.tsx`
```typescript
'use client'

import { use[Entity]s } from '@/hooks/use-[feature]'
import { [Entity]Card } from './[entity]-card'
import { LoadingSpinner } from '@/components/shared/loading-spinner'
import { EmptyState } from '@/components/shared/empty-state'

interface [Entity]ListProps {
  // props derived from phase2_handoff.json screen_specs for this screen
}

export function [Entity]List({ ...props }: [Entity]ListProps) {
  const { data, isLoading, error } = use[Entity]s()

  if (isLoading) return <LoadingSpinner />
  if (error) return <div>Something went wrong. Please try again.</div>
  if (!data?.data?.length) return <EmptyState message="No [entity]s yet." />

  return (
    <div className="[layout classes from phase2_handoff theme_bundle]">
      {data.data.map(item => (
        <[Entity]Card key={item.id} item={item} />
      ))}
    </div>
  )
}
```

### Page
File: `src/app/(app)/[feature]/page.tsx`
```typescript
import { [Entity]List } from '@/components/[feature]/[entity]-list'

export const metadata = {
  title: '[Feature name] | [App name]',
}

export default function [Feature]Page() {
  return (
    <main>
      <h1 className="[heading classes from theme]">[Feature heading]</h1>
      <[Entity]List />
    </main>
  )
}
```

---

## Special Pattern: Signed URL File Access

Use this pattern when the feature involves accessing private files.
Derived from phase3_output.json → decisions.storage_strategy === "private_signed_urls"

### API Route: Mint Signed URL
File: `src/app/api/[entity]-files/[id]/signed-url/route.ts`
```typescript
import { NextRequest, NextResponse } from 'next/server'
import { createClient } from '@/lib/supabase/server'
import { createServiceClient } from '@/lib/supabase/service' // uses SERVICE_ROLE_KEY

export async function POST(
  _request: NextRequest,
  { params }: { params: Promise<{ id: string }> }
) {
  try {
    // 1. Auth check
    const supabase = await createClient()
    const { data: { user }, error: authError } = await supabase.auth.getUser()
    if (authError || !user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 })
    }

    const { id } = await params

    // 2. DB permission check (RLS enforces this — just attempt the read)
    const { data: file, error: fileError } = await supabase
      .from('[file_table]')
      .select('*, [parent_table](*)')
      .eq('id', id)
      .single()

    if (fileError || !file) {
      return NextResponse.json({ error: 'Not found or access denied' }, { status: 404 })
    }

    // 3. Mint signed URL using service client
    const serviceClient = createServiceClient()
    const { data: signedUrlData, error: urlError } = await serviceClient
      .storage
      .from('[bucket_name]')
      .createSignedUrl(file.storage_path, 300) // 300 second expiry

    if (urlError || !signedUrlData) {
      return NextResponse.json({ error: 'Could not generate file URL' }, { status: 500 })
    }

    return NextResponse.json({ url: signedUrlData.signedUrl })
  } catch (error) {
    console.error('[POST signed-url]', error)
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 })
  }
}
```

### src/lib/supabase/service.ts (server-only, uses SERVICE_ROLE_KEY)
```typescript
import { createClient } from '@supabase/supabase-js'
import type { Database } from '@/types/database.types'

/**
 * Server-only Supabase client with service role.
 * ONLY use for operations that must bypass RLS (e.g., minting signed URLs).
 * NEVER import this in client components or expose to the browser.
 */
export function createServiceClient() {
  return createClient<Database>(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.SUPABASE_SERVICE_ROLE_KEY!,
    { auth: { persistSession: false } }
  )
}
```

---

## Auth Feature Patterns

### Sign-up Page
File: `src/app/(auth)/sign-up/page.tsx`
Standard email + password form using Supabase Auth.
On success → redirect to onboarding if profile incomplete, else to /app.

### Sign-in Page
File: `src/app/(auth)/sign-in/page.tsx`
Email + password form. Show OAuth buttons for each provider in
phase3_output.json → decisions.auth_providers (excluding email_password).

### Password Reset
Two steps:
1. `/reset-password` — email input form → calls supabase.auth.resetPasswordForEmail()
2. `/reset-password/confirm` — new password form (handles the magic link callback)

### OAuth Callback
File: `src/app/auth/callback/route.ts`
```typescript
import { NextRequest, NextResponse } from 'next/server'
import { createClient } from '@/lib/supabase/server'

export async function GET(request: NextRequest) {
  const { searchParams, origin } = new URL(request.url)
  const code = searchParams.get('code')
  const next = searchParams.get('next') ?? '/app'

  if (code) {
    const supabase = await createClient()
    await supabase.auth.exchangeCodeForSession(code)
  }

  return NextResponse.redirect(`${origin}${next}`)
}
```
