---
name: cc-skill-continuous-learning
description: "Use when configuring session-end Stop hooks to automatically evaluate coding transcripts and extract reusable debugging, error-resolution, and workflow patterns into learned skills."
---

# Continuous Learning (Session Pattern Extractor)

Automatically evaluate completed coding sessions at termination (`Stop` hook) to identify non-obvious error resolutions, user corrections, debugging techniques, and project-specific workarounds—saving them as reusable learned skills.

## When to Use

- Setting up automatic post-session learning hooks in Claude Code or compatible CLI agents
- Configuring thresholds and pattern filters via [`config.json`](./config.json)
- Running or customizing [`evaluate-session.sh`](./evaluate-session.sh) to mine session transcripts

## Why Use the `Stop` Hook

| Hook Event | Execution Frequency | Impact |
| :--- | :--- | :--- |
| `Stop` (Recommended) | Once at session end | Zero per-turn latency; evaluates complete session context |
| `UserPromptSubmit` | Every user message | Adds latency and token overhead on every turn |

## Bundled Resources

- [`evaluate-session.sh`](./evaluate-session.sh) — Bash `Stop` hook script that inspects `CLAUDE_TRANSCRIPT_PATH`, verifies minimum session length, and triggers skill extraction into `~/.claude/skills/learned/`.
- [`config.json`](./config.json) — JSON configuration controlling `min_session_length`, `extraction_threshold`, `learned_skills_path`, `patterns_to_detect`, and `ignore_patterns`.

## Setup Workflow

1. **Configure Thresholds in [`config.json`](./config.json)**:
   ```json
   {
     "min_session_length": 10,
     "extraction_threshold": "medium",
     "auto_approve": false,
     "learned_skills_path": "~/.claude/skills/learned/",
     "patterns_to_detect": [
       "error_resolution",
       "user_corrections",
       "workarounds",
       "debugging_techniques",
       "project_specific"
     ],
     "ignore_patterns": [
       "simple_typos",
       "one_time_fixes",
       "external_api_issues"
     ]
   }
   ```

2. **Register [`evaluate-session.sh`](./evaluate-session.sh) in `~/.claude/settings.json`**:
   ```json
   {
     "hooks": {
       "Stop": [
         {
           "matcher": "*",
           "hooks": [
             {
               "type": "command",
               "command": "~/.claude/skills/cc-skill-continuous-learning/evaluate-session.sh"
             }
           ]
         }
       ]
     }
   }
   ```

3. **Make the Script Executable**:
   ```bash
   chmod +x evaluate-session.sh
   ```

## Common Mistakes & Guardrails

- **Extracting One-Off Noise**: Never create learned skills for transient network outages, typos, or single-use fixes (`ignore_patterns` in [`config.json`](./config.json)).
- **Missing `jq` Dependency**: [`evaluate-session.sh`](./evaluate-session.sh) uses `jq` to read [`config.json`](./config.json); verify `jq --version` is installed on the host.
- **Auto-Approving Unreviewed Skills**: Keep `"auto_approve": false` until extracted skills consistently pass quality checks.
