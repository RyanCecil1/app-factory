# Monitoring Setup Reference

Use this file in Step 6 to confirm monitoring is live before Phase 6 unlocks.
Monitoring is non-negotiable — Phase 6 does not unlock until it is confirmed.

---

## Required Monitoring (minimum for any app)

### 1. Error Tracking — Sentry

#### Setup (generate these files)

Install:
```bash
npm install @sentry/nextjs
npx @sentry/wizard@latest -i nextjs
```

The Sentry wizard generates:
- sentry.client.config.ts
- sentry.server.config.ts
- sentry.edge.config.ts
- next.config.ts (updated with Sentry plugin)

#### Manual configuration if wizard is unavailable

sentry.client.config.ts:
```typescript
import * as Sentry from '@sentry/nextjs'

Sentry.init({
  dsn: process.env.NEXT_PUBLIC_SENTRY_DSN,
  tracesSampleRate: 0.1, // 10% of transactions
  debug: false,
  replaysOnErrorSampleRate: 1.0,
  replaysSessionSampleRate: 0.01, // 1% of sessions
  integrations: [
    Sentry.replayIntegration(),
  ],
})
```

sentry.server.config.ts:
```typescript
import * as Sentry from '@sentry/nextjs'

Sentry.init({
  dsn: process.env.NEXT_PUBLIC_SENTRY_DSN,
  tracesSampleRate: 0.1,
  debug: false,
})
```

#### Required env vars to add
```
NEXT_PUBLIC_SENTRY_DSN=[from sentry.io → Project → Settings → Client Keys]
SENTRY_AUTH_TOKEN=[from sentry.io → Settings → Auth Tokens] (server-only)
SENTRY_ORG=[your Sentry org slug]
SENTRY_PROJECT=[your Sentry project slug]
```

#### Verification test
After deploying to staging with Sentry configured:
1. Intentionally trigger an error (visit a non-existent route)
2. Check Sentry dashboard — error should appear within 30 seconds
3. Confirm the error includes: stack trace, user context, URL

### 2. Key Event Logging

Derive the event list from /docs/phase3/observability.md → events.
Generate a typed analytics helper:

src/lib/analytics.ts:
```typescript
type EventName = 
  | 'user_signed_up'
  | 'user_signed_in'
  | 'password_reset_requested'
  // Add all events from /docs/phase3/observability.md here

interface EventProperties {
  [key: string]: string | number | boolean | undefined
}

/**
 * Log an analytics event.
 * Currently logs to console (replace with your analytics provider).
 * Events are also captured by Sentry breadcrumbs automatically.
 */
export function trackEvent(name: EventName, properties?: EventProperties) {
  // Log to console in development
  if (process.env.NODE_ENV === 'development') {
    console.log('[Analytics]', name, properties)
  }

  // Add your analytics provider here (GA4, Mixpanel, Segment, etc.)
  // Example: window.gtag?.('event', name, properties)
  // Example: analytics.track(name, properties)
}
```

#### Verification
After deploying, check that events fire by:
1. Signing in → verify 'user_signed_in' appears in console (dev) or analytics
2. Performing a core action → verify the corresponding event fires
3. If Sentry is set up: check Sentry breadcrumbs show the events

### 3. Uptime Monitoring

Minimum: Vercel Analytics (free, built-in).
Enable in: vercel.com → [Project] → Analytics → Enable

Recommended additions:
- UptimeRobot (free): monitors your production URL every 5 minutes
  → Set up at uptimerobot.com → Add New Monitor → HTTP(s)
  → URL: [production URL]
  → Alert contact: [email]

---

## Monitoring Confirmation Checklist (Step 6 gate)

The agent asks the user to confirm each of these before approving Phase 6:

```
MONITORING CONFIRMATION

[ ] Sentry DSN added to Vercel environment variables (NEXT_PUBLIC_SENTRY_DSN)
[ ] Sentry auth token added (SENTRY_AUTH_TOKEN) — server-only
[ ] Sentry error verified: triggered a test error on staging, saw it in Sentry
[ ] Key events verified: performed core actions on staging, events are firing
[ ] Uptime monitor configured for production URL
[ ] Alert contact set (email or Slack) for error spikes

Reply MONITORING CONFIRMED when all items are checked.
```

---

## Optional Analytics (add if capability_flags includes J — Analytics/Dashboard)

If the project has analytics requirements, also generate:

GA4 setup (if chosen):
```typescript
// src/app/layout.tsx — add to root layout
import { GoogleAnalytics } from '@next/third-parties/google'

// In the <body>:
<GoogleAnalytics gaId={process.env.NEXT_PUBLIC_GA_ID!} />
```

Add env var: NEXT_PUBLIC_GA_ID (client-safe)
