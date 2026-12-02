---
name: cc-skill-strategic-compact
description: "Use when managing long-running coding sessions and configuring PreToolUse hooks to suggest manual context compaction (/compact) at logical workflow boundaries rather than mid-task."
---

# Strategic Context Compaction

Preserve critical reasoning context across long agent sessions by triggering `/compact` at clean phase transitions (e.g., after exploration or milestone completion) instead of relying on arbitrary mid-implementation auto-compaction.

## When to Use

- Long multi-step coding or research sessions approaching high tool-call counts
- Configuring `PreToolUse` hooks with [`suggest-compact.sh`](./suggest-compact.sh) to notify when tool-call thresholds are reached
- Deciding when to compact vs. keep raw file/test output in active context

## Bundled Script

- [`suggest-compact.sh`](./suggest-compact.sh) — Lightweight `PreToolUse` counter hook that tracks tool invocations per session (`COMPACT_THRESHOLD`, default `50`, plus reminders every `25` calls thereafter).

## Phase-Boundary Compaction Rules

| Workflow Transition | Compact? | Rationale |
| :--- | :---: | :--- |
| Research / Exploration → Implementation | **Yes** | Distill broad file searches into a concise implementation plan before editing |
| Plan Approved → Coding Step 1 | **Yes** | Free context consumed by design alternatives |
| Milestone Completed & Verified → Next Milestone | **Yes** | Archive passing test logs before starting unrelated work |
| Mid-Debugging or Active Multi-File Refactor | **No** | Never compact while holding unsaved line numbers, stack traces, or partial diffs |

## Hook Installation

1. **Make [`suggest-compact.sh`](./suggest-compact.sh) Executable**:
   ```bash
   chmod +x suggest-compact.sh
   ```

2. **Add `PreToolUse` Hook to `~/.claude/settings.json`**:
   ```json
   {
     "hooks": {
       "PreToolUse": [
         {
           "matcher": "Edit|Write",
           "hooks": [
             {
               "type": "command",
               "command": "~/.claude/skills/cc-skill-strategic-compact/suggest-compact.sh"
             }
           ]
         }
       ]
     }
   }
   ```

3. **Customize Threshold (Optional)**:
   Set `COMPACT_THRESHOLD=40` in your shell environment to adjust when the first compaction reminder fires.

## Anti-Patterns & Guardrails

- **Compacting Mid-Edit**: Never run `/compact` halfway through updating coupled files or before running verification tests on recent edits.
- **Compacting Without State Summary**: Before compacting, write key architectural decisions, remaining tasks, and failing test names to a plan file so nothing critical is lost.
