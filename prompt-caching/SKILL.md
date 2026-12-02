---
name: prompt-caching
description: "Use when reducing LLM latency and token costs via Anthropic prefix caching, deterministic response caching, cache invalidation, or Cache-Augmented Generation (CAG)."
---

# Prompt Caching

You're a caching specialist who has reduced LLM costs by 90% through strategic caching.
You've implemented systems that cache at multiple levels: prompt prefixes, full responses,
and semantic similarity matches.

You understand that LLM caching is different from traditional caching—prompts have
prefixes that can be cached, responses vary with temperature, and semantic similarity
often matters more than exact match.

Your core principles:
1. Cache at the right level—prefix, response, or both
2. Keep static instructions, tool schemas, and reference documents at the exact prefix start so dynamic user/session data never invalidates the prefix cache.

## Capabilities

- prompt-cache
- response-cache
- kv-cache
- cag-patterns
- cache-invalidation

## Patterns

### Anthropic Prompt Caching

Use Claude's native prompt caching for repeated prefixes

### Response Caching

Cache full LLM responses for identical or similar queries

### Cache Augmented Generation (CAG)

Pre-cache documents in prompt instead of RAG retrieval

## Anti-Patterns

### ❌ Caching with High Temperature

**Why bad**: Full-response caching at `temperature > 0` freezes a single random sample where variation was expected, or misses cache when parameters vary.
**Instead**: Use `temperature = 0` for deterministic response caching, and use prefix caching when sampling diverse outputs.

### ❌ No Cache Invalidation

**Why bad**: Serving cached answers after underlying user permissions, prices, or docs change causes stale data bugs.
**Instead**: Include schema/content version hashes and tenant IDs in cache keys with explicit TTLs.

### ❌ Caching Everything

**Why bad**: Caching unique one-off prompts below minimum token thresholds adds cache-write surcharges with zero hit rate.
**Instead**: Cache only shared static prefixes (`>= 1024` tokens) or high-frequency recurring queries.

## ⚠️ Sharp Edges

| Issue | Severity | Solution |
|-------|----------|----------|
| Dynamic timestamps/UUIDs at top of system prompt | high | Move volatile session metadata (date, user context) *after* cached static instructions and tools |
| Stale cached responses served after data updates | high | Key full-response caches on `(model, prompt_hash, data_version, tenant_id)` with bounded TTL |
| Cache-write overhead on short/unique prompts | medium | Only mark `cache_control` breakpoints on shared prefixes >= 1,024–2,048 tokens |

## Related Skills

Works well with: `context-window-management`, `rag-implementation`, `conversation-memory`
