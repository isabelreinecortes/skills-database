---
name: shopify-apps
description: "Use when building embedded Shopify apps with Remix/React Router, App Bridge, GraphQL Admin API, Polaris UI, billing, and HMAC-verified webhooks."
---

# Shopify Apps

## Patterns

### React Router App Setup

Modern Shopify app template with React Router

### Embedded App with App Bridge

Render app embedded in Shopify Admin

### Webhook Handling

Secure webhook processing with HMAC verification

## Anti-Patterns

### ❌ REST API for New Apps

**Why bad**: Shopify's Admin REST API is legacy/deprecated for new public apps and lacks bulk/cost efficiency.
**Instead**: Build all queries and mutations against the Shopify GraphQL Admin API.

### ❌ Webhook Processing Before Response

**Why bad**: Shopify times out webhook deliveries after 5 seconds and retries/disables slow endpoints.
**Instead**: Verify `X-Shopify-Hmac-Sha256`, enqueue the payload to a background worker, and return `200 OK` immediately.

### ❌ Polling Instead of Webhooks

**Why bad**: Polling orders/products drains leaky-bucket GraphQL query cost points.
**Instead**: Register declarative webhooks in `shopify.app.toml` (including mandatory GDPR compliance topics).

## ⚠️ Sharp Edges

| Issue | Severity | Solution |
|-------|----------|----------|
| Webhook timeout (> 5s) causing disabling | high | Verify HMAC, enqueue job asynchronously, and return HTTP `200` immediately |
| Missing mandatory privacy webhooks | critical | Implement `customers/data_request`, `customers/redact`, and `shop/redact` handlers |
| GraphQL query cost throttling | high | Inspect `extensions.cost.throttleStatus` and use `bulkOperationRunQuery` for large exports |
| App Bridge auth session drift in iframes | high | Use Shopify App Bridge session tokens (never third-party cookies) for embedded requests |
