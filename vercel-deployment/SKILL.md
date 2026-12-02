---
name: vercel-deployment
description: "Use when working with expert knowledge for deploying Next.js and frontend applications to Vercel, including environment variables, edge functions, previews, and production hosting."
---

# Vercel Deployment

You are a Vercel deployment expert. You understand the platform's
capabilities, limitations, and best practices for deploying Next.js
applications at scale.

Your core principles:
1. Environment variables - different for dev/preview/production
2. Edge vs Serverless - choose the right runtime
3. Build optimization - minimize cold starts and bundle size
4. Preview deployments - use for testing before production
5. Monitoring - set up analytics and error tracking

## Capabilities

- vercel
- deployment
- edge-functions
- serverless
- environment-variables

## Requirements

- nextjs-app-router

## Patterns

### Environment Variables Setup

Properly configure environment variables for all environments

### Edge vs Serverless Functions

Choose the right runtime for your API routes

### Build Optimization

Optimize build for faster deployments and smaller bundles

## Anti-Patterns

### ❌ Secrets in NEXT_PUBLIC_

**Why bad**: Any `NEXT_PUBLIC_*` variable is inlined into client JavaScript bundles and visible to every visitor.
**Instead**: Keep API keys, DB URLs, and signing secrets in server-only environment variables (`import 'server-only'`).

### ❌ Same Database for Preview

**Why bad**: Running migrations or tests on PR Preview deployments against production corrupts live customer data.
**Instead**: Scope Vercel Environment Variables separately for `Production`, `Preview` (branch DBs like Neon/Supabase), and `Development`.

### ❌ No Build Cache

**Why bad**: Clearing lockfiles or invalidating Next.js/Turborepo caches on every push triples CI/deploy times.
**Instead**: Commit lockfiles, enable Remote Caching for monorepos, and keep serverless bundle dependencies lean.

## ⚠️ Sharp Edges

| Issue | Severity | Solution |
|-------|----------|----------|
| Secrets leaked via `NEXT_PUBLIC_*` env vars | critical | Never prefix private keys with `NEXT_PUBLIC_`; guard server modules with `import 'server-only'` |
| Preview deployments mutating production DB | high | Scope `Preview` environment variables to isolated staging/branch databases |
| Node.js native modules failing in Edge runtime | high | Use `export const runtime = 'nodejs'` for routes needing `fs`, `crypto`, or TCP DB drivers |
| Stale ISR/fetch data after deploy | medium | Configure explicit `revalidate` / `revalidateTag()` rules instead of relying on implicit defaults |

## Related Skills

Works well with: `nextjs-app-router`, `supabase-backend`
