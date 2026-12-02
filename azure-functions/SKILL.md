---
name: azure-functions
description: "Use for expert patterns for Azure Functions development including isolated worker model, Durable Functions orchestration, cold start optimization, and production patterns."
---

# Azure Functions

## Patterns

### Isolated Worker Model (.NET)

Modern .NET execution model with process isolation

### Node.js v4 Programming Model

Modern code-centric approach for TypeScript/JavaScript

### Python v2 Programming Model

Decorator-based approach for Python functions

## Anti-Patterns

### ❌ Blocking Async Calls

**Why bad**: Calling `.Result` or `.Wait()` starves the thread pool and causes host deadlocks under load.
**Instead**: Use `async`/`await` end-to-end across all triggers and I/O calls.

### ❌ New HttpClient Per Request

**Why bad**: Instantiating `new HttpClient()` inside a function exhausts outbound SNAT ports.
**Instead**: Inject a singleton/pooled client via `IHttpClientFactory` or module-scope reuse.

### ❌ In-Process Model for New Projects

**Why bad**: The legacy .NET in-process model is deprecated and couples function runtime to host assemblies.
**Instead**: Use the .NET Isolated Worker model, Node.js v4 model, or Python v2 decorator model.

## ⚠️ Sharp Edges

| Issue | Severity | Solution |
|-------|----------|----------|
| Consumption plan 5–10 min HTTP timeout | high | Offload long-running workflows to Durable Functions async HTTP 202 polling |
| Outbound SNAT port exhaustion | high | Register HTTP/SDK clients via `IHttpClientFactory` / module-level singletons |
| Cold starts on latency-sensitive APIs | medium | Use Flex Consumption / Premium plan with warmup triggers and minimal package size |
| Missing distributed traces in production | medium | Enable Application Insights sampling and propagate correlation headers |
