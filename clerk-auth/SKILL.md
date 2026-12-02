---
name: clerk-auth
description: "Use when integrating Clerk authentication in Next.js or React—covering clerkMiddleware, protected routes, organizations, Svix webhooks, and user synchronization."
---

# Clerk Authentication

## Patterns

### Next.js App Router Setup

Complete Clerk setup for Next.js 14/15 App Router.

Includes ClerkProvider, environment variables, and basic
sign-in/sign-up components.

Key components:
- ClerkProvider: Wraps app for auth context
- <SignIn />, <SignUp />: Pre-built auth forms
- <UserButton />: User menu with session management


### Middleware Route Protection

Protect routes using clerkMiddleware and createRouteMatcher.

Best practices:
- Single middleware.ts file at project root
- Use createRouteMatcher for route groups
- auth.protect() for explicit protection
- Centralize all auth logic in middleware


### Server Component Authentication

Access auth state in Server Components using auth() and currentUser().

Key functions:
- auth(): Returns userId, sessionId, orgId, claims
- currentUser(): Returns full User object
- Both require clerkMiddleware to be configured


## ⚠️ Sharp Edges

| Issue | Severity | Solution |
|-------|----------|----------|
| Missing `clerkMiddleware` on API routes | critical | Match both app pages and `/(api|trpc)(.*)` in `middleware.ts` config |
| Unverified Clerk webhook payloads | critical | Verify `svix-id`, `svix-timestamp`, and `svix-signature` headers with `svix` |
| Trusting client-passed `userId` | high | Always read `const { userId, orgId } = await auth()` on the server |
| Out-of-sync local user table | medium | Upsert `user.created` / `user.updated` / `user.deleted` idempotently via webhooks |
