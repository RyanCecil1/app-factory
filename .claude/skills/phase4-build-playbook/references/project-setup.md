# Project Setup Reference (Sub-Phase 4.1)

Use this file when executing Sub-Phase 4.1.
Generate every file listed here before writing any feature code.
The stack is derived from phase3_output.json → decisions.

---

## Repo Folder Structure

Generate this folder structure for a Next.js App Router + Supabase project.
Adapt top-level names if the stack differs (check phase3_output.json → decisions.frontend).

```
/repo
├── .github/
│   └── workflows/
│       └── ci.yml                  # lint → type-check → test → build
├── src/
│   ├── app/                        # Next.js App Router pages
│   │   ├── (auth)/                 # Auth route group
│   │   │   ├── sign-in/
│   │   │   │   └── page.tsx
│   │   │   ├── sign-up/
│   │   │   │   └── page.tsx
│   │   │   └── reset-password/
│   │   │       └── page.tsx
│   │   ├── (app)/                  # Protected route group
│   │   │   ├── layout.tsx          # Auth guard lives here
│   │   │   └── onboarding/
│   │   │       └── page.tsx
│   │   ├── api/                    # API route handlers
│   │   │   └── [feature]/
│   │   │       └── route.ts
│   │   ├── layout.tsx              # Root layout
│   │   └── page.tsx                # Root page (redirect to app or sign-in)
│   ├── components/
│   │   ├── ui/                     # shadcn/ui components (auto-generated)
│   │   ├── [feature]/              # Feature-specific components
│   │   └── shared/                 # Truly reusable across features
│   │       ├── error-boundary.tsx
│   │       ├── loading-spinner.tsx
│   │       ├── empty-state.tsx
│   │       └── toast-provider.tsx
│   ├── lib/
│   │   ├── supabase/
│   │   │   ├── client.ts           # Browser Supabase client
│   │   │   ├── server.ts           # Server Supabase client
│   │   │   └── middleware.ts       # Auth middleware helper
│   │   ├── validations/            # Zod schemas (one file per entity)
│   │   ├── utils.ts                # Shared utility functions
│   │   └── constants.ts            # App-wide constants
│   ├── services/                   # Business logic layer (pure functions)
│   │   └── [feature].service.ts    # One file per feature
│   ├── hooks/                      # Custom React hooks
│   │   └── use-[feature].ts
│   ├── types/
│   │   ├── database.types.ts       # Auto-generated from Supabase schema
│   │   └── index.ts                # App-level TypeScript types
│   └── middleware.ts               # Next.js middleware (auth guard)
├── supabase/
│   └── migrations/                 # SQL migration files
│       └── 00001_initial_schema.sql
├── tests/
│   ├── unit/                       # Unit tests for services + utils
│   ├── component/                  # Component tests (React Testing Library)
│   ├── integration/                # API route integration tests
│   └── e2e/                        # Playwright e2e tests
│       ├── playwright.config.ts
│       └── [feature].spec.ts
├── .env.example                    # Env var template (NO real values)
├── .eslintrc.json
├── .prettierrc
├── .gitignore
├── next.config.ts
├── tailwind.config.ts
├── tsconfig.json
├── vitest.config.ts
├── package.json
└── README.md
```

---

## Config Files to Generate

### tsconfig.json
```json
{
  "compilerOptions": {
    "target": "ES2017",
    "lib": ["dom", "dom.iterable", "esnext"],
    "allowJs": true,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "esnext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "preserve",
    "incremental": true,
    "plugins": [{ "name": "next" }],
    "paths": {
      "@/*": ["./src/*"]
    }
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx", ".next/types/**/*.ts"],
  "exclude": ["node_modules"]
}
```

### .eslintrc.json
```json
{
  "extends": [
    "next/core-web-vitals",
    "next/typescript",
    "plugin:jsx-a11y/recommended"
  ],
  "rules": {
    "no-console": ["warn", { "allow": ["warn", "error"] }],
    "@typescript-eslint/no-explicit-any": "error",
    "@typescript-eslint/no-unused-vars": "error"
  }
}
```

### .prettierrc
```json
{
  "semi": false,
  "singleQuote": true,
  "tabWidth": 2,
  "trailingComma": "es5",
  "printWidth": 100
}
```

### .gitignore
```
# Dependencies
node_modules/

# Next.js
.next/
out/

# Environment (NEVER commit real env files)
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# Supabase
.supabase/

# Testing
coverage/
test-results/
playwright-report/

# Misc
.DS_Store
*.log
```

### .env.example
```bash
# Supabase — client-safe (can be public)
NEXT_PUBLIC_SUPABASE_URL=your-project-url-here
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key-here

# Supabase — server-only (NEVER expose to browser)
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key-here

# Auth redirect (for password reset magic links)
SUPABASE_AUTH_REDIRECT_URL=http://localhost:3000

# Add any other env vars from /docs/phase3/infra.md here
```

### vitest.config.ts
```typescript
import { defineConfig } from 'vitest/config'
import react from '@vitejs/plugin-react'
import path from 'path'

export default defineConfig({
  plugins: [react()],
  test: {
    environment: 'jsdom',
    globals: true,
    setupFiles: ['./tests/setup.ts'],
    coverage: {
      provider: 'v8',
      reporter: ['text', 'json', 'html'],
      thresholds: {
        lines: 80,
        functions: 80,
        branches: 80,
        statements: 80,
      },
      exclude: [
        'node_modules/',
        'tests/',
        '**/*.config.*',
        '**/types/**',
        '.next/',
      ],
    },
  },
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
    },
  },
})
```

### tests/setup.ts
```typescript
import '@testing-library/jest-dom'
import { vi } from 'vitest'

// Mock Supabase client for all tests
vi.mock('@/lib/supabase/client', () => ({
  createClient: vi.fn(() => ({
    auth: {
      getUser: vi.fn(),
      signInWithPassword: vi.fn(),
      signUp: vi.fn(),
      signOut: vi.fn(),
      resetPasswordForEmail: vi.fn(),
    },
    from: vi.fn(() => ({
      select: vi.fn().mockReturnThis(),
      insert: vi.fn().mockReturnThis(),
      update: vi.fn().mockReturnThis(),
      delete: vi.fn().mockReturnThis(),
      eq: vi.fn().mockReturnThis(),
      single: vi.fn(),
    })),
  })),
}))
```

### tests/e2e/playwright.config.ts
```typescript
import { defineConfig, devices } from '@playwright/test'

export default defineConfig({
  testDir: './tests/e2e',
  fullyParallel: true,
  forbidOnly: !!process.env.CI,
  retries: process.env.CI ? 2 : 0,
  reporter: 'html',
  use: {
    baseURL: 'http://localhost:3000',
    trace: 'on-first-retry',
  },
  projects: [
    { name: 'chromium', use: { ...devices['Desktop Chrome'] } },
    { name: 'Mobile Chrome', use: { ...devices['Pixel 5'] } },
  ],
  webServer: {
    command: 'npm run dev',
    url: 'http://localhost:3000',
    reuseExistingServer: !process.env.CI,
  },
})
```

### .github/workflows/ci.yml
```yaml
name: CI

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

jobs:
  ci:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Lint
        run: npm run lint

      - name: Type check
        run: npm run type-check

      - name: Unit + Component + Integration tests
        run: npm run test:coverage

      - name: Build
        run: npm run build
        env:
          NEXT_PUBLIC_SUPABASE_URL: ${{ secrets.NEXT_PUBLIC_SUPABASE_URL }}
          NEXT_PUBLIC_SUPABASE_ANON_KEY: ${{ secrets.NEXT_PUBLIC_SUPABASE_ANON_KEY }}

      - name: Upload coverage report
        uses: actions/upload-artifact@v4
        with:
          name: coverage-report
          path: coverage/
```

### package.json (scripts section — merge with full package.json)
```json
{
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint",
    "type-check": "tsc --noEmit",
    "test": "vitest",
    "test:coverage": "vitest run --coverage",
    "test:e2e": "playwright test",
    "test:e2e:ui": "playwright test --ui",
    "db:generate-types": "supabase gen types typescript --local > src/types/database.types.ts"
  }
}
```

### README.md template
```markdown
# [PROJECT_NAME]

[1-2 sentence description from discovery_pack.json → problem_statement]

## Tech Stack
- Frontend: [from phase3_output.json → decisions.frontend]
- Backend: [from phase3_output.json → decisions.backend]
- Deploy: [from phase3_output.json → decisions.deploy]

## Getting Started

### Prerequisites
- Node.js 20+
- A Supabase project (create at supabase.com)

### Setup
1. Clone the repo
2. `npm install`
3. Copy `.env.example` to `.env.local` and fill in your values
4. Run database migrations: see `supabase/migrations/`
5. `npm run dev`

## Running Tests
- Unit + component: `npm test`
- With coverage: `npm run test:coverage`
- E2E: `npm run test:e2e`

## Project Structure
[brief description of /src/app, /src/components, /src/services, /src/lib]

## Environment Variables
See `.env.example` for all required variables.
⚠️ Never commit `.env.local` or any file with real credentials.
```

---

## Initial Database Migration

Generate `supabase/migrations/00001_initial_schema.sql` with:
- All tables from /docs/phase3/erd.mmd
- All RLS enable statements (ALTER TABLE x ENABLE ROW LEVEL SECURITY)
- RLS policies in plain SQL translated from /docs/phase3/security.md
- Indexes on all foreign key columns and commonly filtered columns
- updated_at trigger function (reusable across tables)

Migration file structure:
```sql
-- ============================================================
-- Migration: 00001_initial_schema
-- Project: [PROJECT_NAME]
-- Generated from: /docs/phase3/erd.mmd + /docs/phase3/security.md
-- ============================================================

-- Extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- [Tables — one block per table, in dependency order]
-- [RLS enable statements]
-- [RLS policies]
-- [Indexes]
-- [Triggers]
```

---

## Supabase Client Files

### src/lib/supabase/client.ts
```typescript
import { createBrowserClient } from '@supabase/ssr'
import type { Database } from '@/types/database.types'

export function createClient() {
  return createBrowserClient<Database>(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!
  )
}
```

### src/lib/supabase/server.ts
```typescript
import { createServerClient } from '@supabase/ssr'
import { cookies } from 'next/headers'
import type { Database } from '@/types/database.types'

export async function createClient() {
  const cookieStore = await cookies()
  return createServerClient<Database>(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
    {
      cookies: {
        getAll() { return cookieStore.getAll() },
        setAll(cookiesToSet) {
          try {
            cookiesToSet.forEach(({ name, value, options }) =>
              cookieStore.set(name, value, options)
            )
          } catch { /* Server component — ignore */ }
        },
      },
    }
  )
}
```

### src/middleware.ts
```typescript
import { createServerClient } from '@supabase/ssr'
import { NextResponse, type NextRequest } from 'next/server'

export async function middleware(request: NextRequest) {
  let supabaseResponse = NextResponse.next({ request })

  const supabase = createServerClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
    {
      cookies: {
        getAll() { return request.cookies.getAll() },
        setAll(cookiesToSet) {
          cookiesToSet.forEach(({ name, value }) =>
            request.cookies.set(name, value)
          )
          supabaseResponse = NextResponse.next({ request })
          cookiesToSet.forEach(({ name, value, options }) =>
            supabaseResponse.cookies.set(name, value, options)
          )
        },
      },
    }
  )

  const { data: { user } } = await supabase.auth.getUser()
  const { pathname } = request.nextUrl

  const authRoutes = ['/sign-in', '/sign-up', '/reset-password']
  const isAuthRoute = authRoutes.some(r => pathname.startsWith(r))

  if (!user && !isAuthRoute) {
    return NextResponse.redirect(new URL('/sign-in', request.url))
  }

  if (user && isAuthRoute) {
    return NextResponse.redirect(new URL('/app', request.url))
  }

  return supabaseResponse
}

export const config = {
  matcher: ['/((?!_next/static|_next/image|favicon.ico|api/auth).*)'],
}
```
