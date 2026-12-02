---
name: plaid-fintech
description: "Use when integrating Plaid APIs for bank Link token flows, `/transactions/sync`, ACH Auth, balance checks, webhook verification, and Link Update Mode."
---

# Plaid Fintech

## Patterns

### Link Token Creation and Exchange

Create a link_token for Plaid Link, exchange public_token for access_token.
Link tokens are short-lived, one-time use. Access tokens don't expire but
may need updating when users change passwords.


### Transactions Sync

Use /transactions/sync for incremental transaction updates. More efficient
than /transactions/get. Handle webhooks for real-time updates instead of
polling.


### Item Error Handling and Update Mode

Handle ITEM_LOGIN_REQUIRED errors by putting users through Link update mode.
Listen for PENDING_DISCONNECT webhook to proactively prompt users.


## Anti-Patterns

### ❌ Storing Access Tokens in Plain Text

**Why bad**: Plaid `access_token` values grant ongoing access to sensitive financial accounts and never expire.
**Instead**: Encrypt `access_token` values at rest (KMS/AES-GCM) and never return them to client browsers.

### ❌ Polling Instead of Webhooks

**Why bad**: Polling orders/products drains leaky-bucket GraphQL query cost points.
**Instead**: Register declarative webhooks in `shopify.app.toml` (including mandatory GDPR compliance topics).

### ❌ Ignoring Item Errors

**Why bad**: Failing to handle `ITEM_LOGIN_REQUIRED` silently halts data sync when a user rotates bank credentials.
**Instead**: Listen for item error webhooks and launch Plaid Link in Update Mode to re-authenticate.

## ⚠️ Sharp Edges

| Issue | Severity | Solution |
|-------|----------|----------|
| Plaintext `access_token` storage or client exposure | critical | Encrypt `access_token` at rest and keep all Plaid secret calls strictly server-side |
| Unverified Plaid webhooks | critical | Verify the `Plaid-Verification` JWT header against Plaid's JWK endpoint |
| Duplicate transactions during re-syncs | high | Persist sync `cursor` atomically and upsert `added`/`modified`/`removed` arrays by `transaction_id` |
| Broken bank connections (`ITEM_LOGIN_REQUIRED`) | high | Launch Plaid Link in Update Mode using a fresh `link_token` scoped to the `access_token` |
