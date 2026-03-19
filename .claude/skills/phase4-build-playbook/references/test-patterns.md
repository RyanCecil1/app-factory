# Test Patterns Reference

Use this file whenever writing tests during Sub-Phase 4.2 (per feature)
and during Sub-Phase 4.3 (full suite verification).

Tests are written alongside each feature — not after all features are done.
Every feature generates 4 test files: unit, component, integration, and e2e.

---

## Test File Map (one set per feature)

| Test type    | File location                                  | Tests what               |
|--------------|------------------------------------------------|--------------------------|
| Unit         | tests/unit/[feature].service.test.ts           | Service layer functions  |
| Component    | tests/component/[feature]/[component].test.tsx | React components         |
| Integration  | tests/integration/[feature].test.ts            | API route handlers       |
| E2E          | tests/e2e/[feature].spec.ts                    | Full user flows          |

---

## Unit Tests (Vitest)

File: `tests/unit/[feature].service.test.ts`

Tests all exported functions in `src/services/[feature].service.ts`.
Mock the Supabase client — never hit a real database in unit tests.

```typescript
import { describe, it, expect, vi, beforeEach } from 'vitest'
import { get[Entity]ById, list[Entity]s, create[Entity] } from '@/services/[feature].service'

// Mock the server Supabase client
vi.mock('@/lib/supabase/server', () => ({
  createClient: vi.fn(),
}))

import { createClient } from '@/lib/supabase/server'

describe('[feature].service', () => {
  let mockSupabase: ReturnType<typeof vi.fn>

  beforeEach(() => {
    vi.clearAllMocks()
    mockSupabase = {
      from: vi.fn().mockReturnThis(),
      select: vi.fn().mockReturnThis(),
      insert: vi.fn().mockReturnThis(),
      update: vi.fn().mockReturnThis(),
      delete: vi.fn().mockReturnThis(),
      eq: vi.fn().mockReturnThis(),
      single: vi.fn(),
      auth: { getUser: vi.fn() },
    }
    vi.mocked(createClient).mockResolvedValue(mockSupabase as any)
  })

  describe('get[Entity]ById', () => {
    it('returns the entity when found', async () => {
      const mock[Entity] = { id: 'test-id', /* other fields */ }
      mockSupabase.single.mockResolvedValueOnce({ data: mock[Entity], error: null })

      const result = await get[Entity]ById('test-id')
      expect(result).toEqual(mock[Entity])
    })

    it('returns null when not found (PGRST116)', async () => {
      mockSupabase.single.mockResolvedValueOnce({
        data: null,
        error: { code: 'PGRST116', message: 'Not found' }
      })

      const result = await get[Entity]ById('nonexistent-id')
      expect(result).toBeNull()
    })

    it('throws on unexpected database error', async () => {
      mockSupabase.single.mockResolvedValueOnce({
        data: null,
        error: { code: 'SOME_ERROR', message: 'DB error' }
      })

      await expect(get[Entity]ById('id')).rejects.toThrow('Failed to get [entity]')
    })
  })

  describe('list[Entity]s', () => {
    it('returns an empty array when no items exist', async () => {
      mockSupabase.select.mockResolvedValueOnce({ data: null, error: null })
      const result = await list[Entity]s()
      expect(result).toEqual([])
    })

    it('returns items when they exist', async () => {
      const mockItems = [{ id: '1' }, { id: '2' }]
      mockSupabase.select.mockResolvedValueOnce({ data: mockItems, error: null })
      const result = await list[Entity]s()
      expect(result).toHaveLength(2)
    })
  })

  describe('create[Entity]', () => {
    it('creates and returns the new entity', async () => {
      const input = { /* valid input fields */ }
      const created = { id: 'new-id', ...input }
      mockSupabase.single.mockResolvedValueOnce({ data: created, error: null })

      const result = await create[Entity](input as any)
      expect(result).toEqual(created)
    })

    it('throws on creation failure', async () => {
      mockSupabase.single.mockResolvedValueOnce({
        data: null, error: { message: 'Insert failed' }
      })
      await expect(create[Entity]({} as any)).rejects.toThrow('Failed to create')
    })
  })
})
```

---

## Component Tests (Vitest + React Testing Library)

File: `tests/component/[feature]/[component].test.tsx`

Tests React components in isolation.
Mock hooks and API calls — never hit real endpoints.

```typescript
import { describe, it, expect, vi } from 'vitest'
import { render, screen, fireEvent, waitFor } from '@testing-library/react'
import { [Entity]List } from '@/components/[feature]/[entity]-list'
import { use[Entity]s } from '@/hooks/use-[feature]'

vi.mock('@/hooks/use-[feature]')

const mockUse[Entity]s = vi.mocked(use[Entity]s)

describe('[Entity]List', () => {
  it('shows loading state initially', () => {
    mockUse[Entity]s.mockReturnValue({
      data: undefined, isLoading: true, error: null
    } as any)

    render(<[Entity]List />)
    expect(screen.getByTestId('loading-spinner')).toBeInTheDocument()
  })

  it('shows empty state when no items', () => {
    mockUse[Entity]s.mockReturnValue({
      data: { data: [] }, isLoading: false, error: null
    } as any)

    render(<[Entity]List />)
    expect(screen.getByText(/no [entity]s yet/i)).toBeInTheDocument()
  })

  it('renders a list item for each entity', () => {
    const mockItems = [
      { id: '1', /* fields matching the entity type */ },
      { id: '2', /* fields matching the entity type */ },
    ]
    mockUse[Entity]s.mockReturnValue({
      data: { data: mockItems }, isLoading: false, error: null
    } as any)

    render(<[Entity]List />)
    expect(screen.getAllByRole('[appropriate role]')).toHaveLength(2)
  })

  it('shows error message on fetch failure', () => {
    mockUse[Entity]s.mockReturnValue({
      data: undefined, isLoading: false, error: new Error('fetch failed')
    } as any)

    render(<[Entity]List />)
    expect(screen.getByText(/something went wrong/i)).toBeInTheDocument()
  })
})
```

Auth form component tests — additional patterns:
```typescript
it('validates required fields before submitting', async () => {
  render(<SignInForm />)
  fireEvent.click(screen.getByRole('button', { name: /sign in/i }))
  await waitFor(() => {
    expect(screen.getByText(/email is required/i)).toBeInTheDocument()
  })
})

it('calls onSubmit with correct values', async () => {
  const onSubmit = vi.fn()
  render(<SignInForm onSubmit={onSubmit} />)
  fireEvent.change(screen.getByLabelText(/email/i), {
    target: { value: 'test@example.com' }
  })
  fireEvent.change(screen.getByLabelText(/password/i), {
    target: { value: 'password123' }
  })
  fireEvent.click(screen.getByRole('button', { name: /sign in/i }))
  await waitFor(() => {
    expect(onSubmit).toHaveBeenCalledWith({
      email: 'test@example.com',
      password: 'password123'
    })
  })
})
```

---

## Integration Tests (Vitest)

File: `tests/integration/[feature].test.ts`

Tests API route handlers end-to-end.
Mock the Supabase client but test the full request → response cycle.
Use Next.js Request/Response objects directly.

```typescript
import { describe, it, expect, vi, beforeEach } from 'vitest'
import { NextRequest } from 'next/server'
import { GET, POST } from '@/app/api/[feature]/route'

vi.mock('@/lib/supabase/server', () => ({
  createClient: vi.fn(),
}))

import { createClient } from '@/lib/supabase/server'

const MOCK_USER = { id: 'user-123', email: 'test@example.com' }

function makeRequest(method: string, body?: object, params?: Record<string, string>) {
  const url = new URL(`http://localhost:3000/api/[feature]`)
  if (params) {
    Object.entries(params).forEach(([k, v]) => url.searchParams.set(k, v))
  }
  return new NextRequest(url, {
    method,
    headers: { 'Content-Type': 'application/json' },
    body: body ? JSON.stringify(body) : undefined,
  })
}

describe('GET /api/[feature]', () => {
  beforeEach(() => {
    vi.mocked(createClient).mockResolvedValue({
      auth: {
        getUser: vi.fn().mockResolvedValue({ data: { user: MOCK_USER }, error: null })
      },
      from: vi.fn().mockReturnValue({
        select: vi.fn().mockReturnThis(),
        eq: vi.fn().mockReturnThis(),
        then: vi.fn().mockResolvedValue({ data: [], error: null }),
      })
    } as any)
  })

  it('returns 401 when not authenticated', async () => {
    vi.mocked(createClient).mockResolvedValueOnce({
      auth: {
        getUser: vi.fn().mockResolvedValue({ data: { user: null }, error: null })
      }
    } as any)

    const response = await GET(makeRequest('GET'))
    expect(response.status).toBe(401)
  })

  it('returns 200 with data when authenticated', async () => {
    const response = await GET(makeRequest('GET'))
    expect(response.status).toBe(200)
    const body = await response.json()
    expect(body).toHaveProperty('data')
  })
})

describe('POST /api/[feature]', () => {
  it('returns 400 on invalid input', async () => {
    vi.mocked(createClient).mockResolvedValueOnce({
      auth: { getUser: vi.fn().mockResolvedValue({ data: { user: MOCK_USER }, error: null }) }
    } as any)

    const response = await POST(makeRequest('POST', { invalid: 'data' }))
    expect(response.status).toBe(400)
  })

  it('returns 201 on valid input', async () => {
    // mock createClient with full chain for insert
    const response = await POST(makeRequest('POST', { /* valid fields */ }))
    expect(response.status).toBe(201)
  })
})
```

---

## E2E Tests (Playwright)

File: `tests/e2e/[feature].spec.ts`

Tests complete user flows from the browser.
Derives test scenarios from phase2_handoff.json → screen_specs.
One spec file per major user flow.

```typescript
import { test, expect } from '@playwright/test'

// Auth helper — reuse across specs
async function signIn(page, email = 'test@example.com', password = 'Test1234!') {
  await page.goto('/sign-in')
  await page.fill('[name="email"]', email)
  await page.fill('[name="password"]', password)
  await page.click('button[type="submit"]')
  await page.waitForURL('**/app**')
}

test.describe('[Feature] flow', () => {
  test.beforeEach(async ({ page }) => {
    // Sign in before each test
    await signIn(page)
  })

  test('user can view [entity] list', async ({ page }) => {
    await page.goto('/app/[feature]')
    await expect(page).toHaveTitle(/[feature name]/i)
    // Derive expected elements from phase2_handoff.json screen_specs
    await expect(page.getByRole('[role]')).toBeVisible()
  })

  test('user can create a new [entity]', async ({ page }) => {
    await page.goto('/app/[feature]')
    await page.click('[data-testid="create-[entity]-button"]')
    await page.fill('[name="[field]"]', 'Test value')
    await page.click('button[type="submit"]')
    await expect(page.getByText('Test value')).toBeVisible()
  })

  test('empty state shows when no [entity]s exist', async ({ page }) => {
    await page.goto('/app/[feature]')
    // Only if list is genuinely empty in test env
    await expect(page.getByText(/no [entity]s yet/i)).toBeVisible()
  })
})

// Auth flow E2E spec
test.describe('Auth flows', () => {
  test('user can sign up with email and password', async ({ page }) => {
    await page.goto('/sign-up')
    await page.fill('[name="email"]', `test+${Date.now()}@example.com`)
    await page.fill('[name="password"]', 'Test1234!')
    await page.click('button[type="submit"]')
    // Should redirect to onboarding or app
    await expect(page).toHaveURL(/\/(onboarding|app)/)
  })

  test('user can sign in with email and password', async ({ page }) => {
    await page.goto('/sign-in')
    await page.fill('[name="email"]', 'existing@example.com')
    await page.fill('[name="password"]', 'Test1234!')
    await page.click('button[type="submit"]')
    await expect(page).toHaveURL(/\/app/)
  })

  test('shows error on invalid credentials', async ({ page }) => {
    await page.goto('/sign-in')
    await page.fill('[name="email"]', 'wrong@example.com')
    await page.fill('[name="password"]', 'wrongpassword')
    await page.click('button[type="submit"]')
    await expect(page.getByText(/invalid.*credentials/i)).toBeVisible()
  })

  test('unauthenticated users are redirected to sign-in', async ({ page }) => {
    await page.goto('/app')
    await expect(page).toHaveURL(/\/sign-in/)
  })

  test('authenticated users cannot access auth pages', async ({ page }) => {
    await signIn(page)
    await page.goto('/sign-in')
    await expect(page).toHaveURL(/\/app/)
  })
})
```

---

## Coverage Targets

These are enforced in vitest.config.ts and must pass for Sub-Phase 4.3 gate:

| Metric     | Minimum |
|------------|---------|
| Lines      | 80%     |
| Functions  | 80%     |
| Branches   | 80%     |
| Statements | 80%     |

Priority coverage areas (must be close to 100%):
- All service layer functions
- All API route auth checks (the 401 paths)
- All zod validation schemas
- All auth flows (sign-up, sign-in, reset)

Lower coverage is acceptable for:
- UI layout components (hard to test exhaustively)
- Error boundary components
- Generated type files

---

## Test Data Strategy

For unit and component tests: use inline mock data (defined in test file).
For integration tests: use mock Supabase client (no real DB).
For E2E tests: use a dedicated test Supabase project with seed data.

Add a `tests/e2e/fixtures/seed.sql` file with test data for E2E runs.
Never share test credentials with production.
