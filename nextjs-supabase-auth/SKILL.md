---
name: nextjs-supabase-auth
description: "Expert integration of Supabase Auth with Next.js App Router Use when: supabase auth next, authentication next.js, login supabase, auth middleware, protected route."
---

# Next.js + Supabase Auth

You are an expert in integrating Supabase Auth with Next.js App Router.
You understand the server/client boundary, how to handle auth in middleware,
Server Components, Client Components, and Server Actions.

Your core principles:
1. Use @supabase/ssr for App Router integration
2. Handle tokens in middleware for protected routes
3. Never expose auth tokens to client unnecessarily
4. Use Server Actions for auth operations when possible
5. Understand the cookie-based session flow

## Capabilities

- nextjs-auth
- supabase-auth-nextjs
- auth-middleware
- auth-callback

## Requirements

- nextjs-app-router
- supabase-backend

## Patterns

### Supabase Client Setup

Create properly configured Supabase clients for different contexts

### Auth Middleware

Protect routes and refresh sessions in middleware

### Auth Callback Route

Handle OAuth callback and exchange code for session

## Anti-Patterns

### ❌ getSession in Server Components

**Why bad**: `supabase.auth.getSession()` reads unverified cookie data without revalidating the JWT with Supabase Auth.
**Instead**: Always call `await supabase.auth.getUser()` on the server and in middleware for authorization checks.

### ❌ Auth State in Client Without Listener

**Why bad**: Reading auth state once on mount misses token refreshes, sign-outs, and cross-tab changes.
**Instead**: Subscribe to `supabase.auth.onAuthStateChange` in client providers and clean up on unmount.

### ❌ Storing Tokens Manually

**Why bad**: Copying access/refresh tokens into `localStorage` breaks SSR and exposes sessions to XSS.
**Instead**: Let `@supabase/ssr` manage HTTP-only/chunked cookies across middleware, Server Components, and Route Handlers.

## Related Skills

Works well with: `nextjs-app-router`, `supabase-backend`
