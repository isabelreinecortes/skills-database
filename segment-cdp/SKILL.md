---
name: segment-cdp
description: "Expert patterns for Segment Customer Data Platform including Analytics.js, event tracking, destinations, and identity resolution. Use when integrating Segment."
---

# Segment CDP

## Patterns

### Analytics.js Browser Integration

Client-side tracking with Analytics.js. Include track, identify, page,
and group calls. Anonymous ID persists until identify merges with user.


### Server-Side Tracking with Node.js

High-performance server-side tracking using @segment/analytics-node.
Non-blocking with internal batching. Essential for backend events,
webhooks, and sensitive data.


### Tracking Plan Design

Design event schemas using Object + Action naming convention.
Define required properties, types, and validation rules.
Connect to Protocols for enforcement.


## Anti-Patterns

### ❌ Dynamic Event Names

**Why bad**: Events like `Clicked Button ${id}` create thousands of distinct event schemas that break downstream warehouses and funnels.
**Instead**: Use static `Object Action` names (`Button Clicked`) and pass variable details in `properties`.

### ❌ Tracking Properties as Events

**Why bad**: Creating separate events (`Order Completed USD`, `Order Completed EUR`) fragments analytics cohorts.
**Instead**: Emit one canonical event (`Order Completed`) with typed properties (`currency: 'USD'`, `revenue: 49.00`).

### ❌ Missing Identify Before Track

**Why bad**: Firing server-side `track` calls without `userId` or `anonymousId` creates orphaned events that never stitch to user profiles.
**Instead**: Call `analytics.identify()` on login/signup and always include `userId` or `anonymousId`.

## ⚠️ Sharp Edges

| Issue | Severity | Solution |
|-------|----------|----------|
| PII leaked into analytics properties | critical | Redact secrets/tokens and enforce schema rules via Segment Protocols |
| Lost events on serverless function exit | high | Call `await analytics.closeAndFlush()` before returning from Lambda/Edge handlers |
| Fragmented anonymous and authenticated profiles | high | Persist `anonymousId` across signup and call `identify(userId)` immediately upon authentication |
