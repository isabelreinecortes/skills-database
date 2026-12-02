---
name: hubspot-integration
description: "Use when working with expert patterns for HubSpot CRM integration including OAuth authentication, CRM objects, associations, batch operations, webhooks, and custom objects."
---

# HubSpot Integration

## Patterns

### OAuth 2.0 Authentication

Secure authentication for public apps

### Private App Token

Authentication for single-account integrations

### CRM Object CRUD Operations

Create, read, update, delete CRM records

## Anti-Patterns

### ❌ Using Deprecated API Keys

**Why bad**: Legacy `hapikey` query parameters are retired and expose full-account credentials in URLs/logs.
**Instead**: Use Private App access tokens (single portal) or OAuth 2.0 (multi-portal apps) in the `Authorization` header.

### ❌ Individual Requests Instead of Batch

**Why bad**: Per-record CRM calls quickly trip HubSpot's 100 req / 10 sec burst rate limits.
**Instead**: Use `/crm/v3/objects/{object}/batch/{create|update|read}` endpoints (up to 100 records per call).

### ❌ Polling Instead of Webhooks

**Why bad**: Polling orders/products drains leaky-bucket GraphQL query cost points.
**Instead**: Register declarative webhooks in `shopify.app.toml` (including mandatory GDPR compliance topics).

## ⚠️ Sharp Edges

| Issue | Severity | Solution |
|-------|----------|----------|
| Unverified HubSpot webhook requests | critical | Validate `X-HubSpot-Signature-v3` HMAC-SHA256 and reject timestamps > 5 minutes old |
| Hitting 100 req / 10s burst limits | high | Use `/batch` endpoints, honor `Retry-After` on `429`, and throttle concurrent workers |
| OAuth access token expiration (30 mins) | high | Proactively refresh tokens via `refresh_token` with distributed lock protection |
| Duplicate Contact/Company creation | medium | Upsert using `idProperty` (e.g. `email` or external unique ID) in batch calls |
