---
name: salesforce-development
description: "Use when developing on Salesforce: Lightning Web Components (LWC `@wire`), bulkified Apex triggers, Queueable async jobs, SOQL/DML governor limits, and SFDX."
---

# Salesforce Development

## Patterns

### Lightning Web Component with Wire Service

Use @wire decorator for reactive data binding with Lightning Data Service
or Apex methods. @wire fits LWC's reactive architecture and enables
Salesforce performance optimizations.


### Bulkified Apex Trigger with Handler Pattern

Apex triggers must be bulkified to handle 200+ records per transaction.
Use handler pattern for separation of concerns, testability, and
recursion prevention.


### Queueable Apex for Async Processing

Use Queueable Apex for async processing with support for non-primitive
types, monitoring via AsyncApexJob, and job chaining. Limit: 50 jobs
per transaction, 1 child job when chaining.


## Anti-Patterns

### ❌ SOQL Inside Loops

**Why bad**: Executing `[SELECT ...]` inside a `for` loop hits Salesforce's synchronous 100-SOQL governor limit on bulk loads.
**Instead**: Collect IDs in a `Set<Id>` first, run a single query before the loop, and index results in a `Map<Id, SObject>`.

### ❌ DML Inside Loops

**Why bad**: Calling `insert`/`update` per record breaches the 150-DML governor limit when Data Loader or integrations send 200 records.
**Instead**: Accumulate modified `SObject` records in a `List<SObject>` and execute one bulk DML statement outside the loop.

### ❌ Hardcoding IDs

**Why bad**: 15/18-character RecordType, Profile, or Queue IDs change across Sandbox and Production orgs.
**Instead**: Resolve RecordTypes via `Schema.SObjectType` `DeveloperName` and store config in Custom Metadata Types.

## ⚠️ Sharp Edges

| Issue | Severity | Solution |
|-------|----------|----------|
| Governor limit `System.LimitException` (100 SOQL / 150 DML) | critical | Bulkify all triggers/services using `Set<Id>` queries and single `List<SObject>` DML operations |
| Recursive trigger infinite loops | high | Guard trigger handlers with transaction-scoped `Set<Id>` processed-record tracking |
| Missing CRUD/FLS security enforcement | critical | Use `WITH USER_MODE` in SOQL/DML or `Security.stripInaccessible()` |
| Mixed DML errors (Setup + Non-Setup objects) | medium | Separate Setup object DML (`User`, `PermissionSetAssignment`) into `Queueable`/`@future` context |
