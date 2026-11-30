# 🧠 Skills Database

**The largest open collection of AI agent skills** — 229 deduplicated, context-optimized instruction modules for Claude, Gemini, Antigravity, Cursor, Windsurf, and other AI coding assistants.

[![Skills](https://img.shields.io/badge/skills-229-blue)](./AGENTS.md)
[![License](https://img.shields.io/badge/license-mixed-green)](#-license)
[![Contributions Welcome](https://img.shields.io/badge/contributions-welcome-brightgreen)](#-contributing)

---

## 🤔 What Are Skills?

Skills are **plug-and-play knowledge modules** that turn a general-purpose AI assistant into a domain expert. Each skill is a self-contained folder with structured instructions, scripts, and resources that an AI agent loads on demand.

**Think of it this way:** instead of explaining your entire tech stack, security policies, or design system every time — you just point the AI to a skill, and it *already knows*.

```
You:   @stripe-integration add subscription billing to my SaaS
AI:    ✓ Loaded stripe-integration skill
       → Setting up Checkout Sessions, webhooks, dunning management...
```

---

## 🚀 Quick Start

### 1. Clone the repository

```bash
git clone https://github.com/isabelrc2/skills-database.git
cd skills-database
```

### 2. Automatic Skill Activation in Any AI Coding Web / IDE

This repository includes universal router files ([**`AGENTS.md`**](./AGENTS.md), [**`CLAUDE.md`**](./CLAUDE.md), and [**`.cursorrules`**](./.cursorrules)) indexing all **229 unique skills**, their file paths, and context-optimized activation triggers.

- **Tools that auto-read `AGENTS.md` / `CLAUDE.md` / `.cursorrules`** (Cursor, Windsurf, Codex, Claude Code, Antigravity, etc.): Simply include or clone this repository into your workspace.
- **Any other Coding Web App / Chat AI** (Claude Web, ChatGPT, Bolt, Lovable, v0, Replit, GitHub Copilot Web, etc.): Point the AI to [`AGENTS.md`](./AGENTS.md) or paste this instruction into your system prompt / project instructions:

```text
Before starting any task, read AGENTS.md in the skills-database repository to find the 1–3 skills matching the current project and task, then read the corresponding <skill-name>/SKILL.md file(s) and follow their instructions.
```

### 3. Or install globally in one command

```powershell
# Windows (PowerShell) — installs to ~/.gemini/config/skills by default (or -Target All)
.\install.ps1
```

```bash
# macOS / Linux / Codespaces — installs to ~/.gemini/config/skills (or pass: claude | gemini | all)
chmod +x install.sh && ./install.sh
```

| Agent | Global / Project Skills Directory |
|-------|-----------------------------------|
| Antigravity (Global) | `~/.gemini/config/skills/` |
| Antigravity (Workspace) | `.agents/skills/` |
| Claude Code | `~/.claude/skills/` or `.claude/skills/` |
| Gemini CLI | `~/.gemini/skills/` or `.gemini/skills/` |
| Cursor / Windsurf / Web IDEs | Auto-routed via [`AGENTS.md`](./AGENTS.md) & [`.cursorrules`](./.cursorrules) |

### 4. Use a skill

```
@brainstorming help me design a task management app
@react-best-practices review my component architecture
@ethical-hacking-methodology run a pentest on my staging server
```

> **Tip:** All 229 `SKILL.md` frontmatter descriptions are context-optimized (`<= 180` characters) so the full skill catalog fits inside your AI agent's system prompt budget without truncation.

---

## 📂 Repository Structure

```
skills-database/
├── AGENTS.md                 # Universal AI agent router & full 229-skill index
├── CLAUDE.md                 # Claude Code auto-router entrypoint
├── .cursorrules              # Cursor / Windsurf auto-router entrypoint
├── install.ps1               # One-command global installer (Windows PowerShell)
├── install.sh                # One-command global installer (macOS / Linux / WSL)
├── <skill-name>/
│   ├── SKILL.md              # Main instruction file with optimized frontmatter (required)
│   ├── scripts/              # Helper scripts & utilities (optional)
│   ├── examples/             # Reference implementations (optional)
│   ├── resources/            # Templates, data files (optional)
│   └── references/           # Additional documentation (optional)
└── README.md
```

Each skill only requires a `SKILL.md` file with YAML frontmatter (`name`, `description`) and markdown instructions.

---

## 🗂️ Skill Categories

### 🎨 Creative & Design
Build beautiful interfaces and visual content.

| Skill | Description |
|-------|-------------|
| `ui-ux-pro-max` | Full design intelligence: 50+ styles, 97 palettes, 57 font pairings, 9 tech stacks |
| `algorithmic-art` | Generate algorithmic art with p5.js |
| `canvas-design` | Design posters and artwork (PNG/PDF) |
| `frontend-design` | Production-grade frontend interfaces |
| `web-artifacts-builder` | Modern web apps with React, Tailwind, Shadcn/ui |
| `theme-factory` | Generate themes for documents and presentations |
| `slack-gif-creator` | High-quality GIFs for Slack |
| `scroll-experience` | Scroll-driven animations and interactions |
| `3d-web-experience` | 3D web experiences and visualizations |
| `interactive-portfolio` | Build interactive portfolio sites |
| `claude-d3js-skill` | Custom SVG charts, graphs, network diagrams, and D3.js visualizations |
| `core-components` | Core component library and design system patterns |
| `tailwind-patterns` | Tailwind CSS v4 design tokens and modern styling patterns |
| `web-design-guidelines` | Web interface guidelines, accessibility, and UX audits |

### 💻 Development & Engineering
Write better code, faster.

| Skill | Description |
|-------|-------------|
| `senior-fullstack` | Full-stack development patterns and best practices |
| `react-best-practices` | Modern React patterns and architecture |
| `nextjs-best-practices` | Next.js app router, SSR, optimization |
| `typescript-expert` | Advanced TypeScript patterns and utilities |
| `python-patterns` | Pythonic patterns and best practices |
| `nodejs-best-practices` | Node.js production patterns |
| `nestjs-expert` | NestJS architecture and patterns |
| `javascript-mastery` | Advanced JavaScript techniques |
| `bun-development` | Bun runtime development |
| `graphql` | GraphQL API design and implementation |
| `prisma-expert` | Prisma ORM best practices |
| `clean-code` | Clean code principles and refactoring |
| `software-architecture` | System design and architecture patterns |
| `architecture` | Software architecture decision records |
| `senior-architect` | Scalable full-stack and mobile system architecture |
| `api-patterns` | REST vs GraphQL vs tRPC design, versioning, and pagination |
| `api-documentation-generator` | Generate developer-friendly API docs from code |
| `app-builder` | Full-stack application builder orchestrator |
| `backend-dev-guidelines` | Node.js/Express/TypeScript microservices guidelines |
| `frontend-dev-guidelines` | React/TypeScript frontend architecture and routing |
| `react-patterns` | Modern React hooks, composition, and TypeScript patterns |
| `react-ui-patterns` | React loading states, error handling, and data fetching UI |
| `database-design` | Schema design, indexing strategy, and ORM selection |
| `postgres-best-practices` | Postgres performance optimization and best practices |
| `file-uploads` | S3, Cloudflare R2, presigned URLs, and multipart uploads |
| `web-performance-optimization` | Core Web Vitals, bundle size, and caching optimization |
| `environment-setup-guide` | Development environment setup and configuration |
| `cc-skill-backend-patterns` | Backend architecture, API design, and DB optimization |
| `cc-skill-frontend-patterns` | React/Next.js state management and UI performance patterns |
| `cc-skill-coding-standards` | Universal TypeScript, React, and Node.js coding standards |
| `cc-skill-clickhouse-io` | ClickHouse query optimization and analytical data engineering |
| `avalonia-layout-zafiro` | Avalonia UI layout with Zafiro shared styles |
| `avalonia-viewmodels-zafiro` | Avalonia ViewModel & Wizard patterns with ReactiveUI |
| `avalonia-zafiro-development` | Avalonia UI development conventions using Zafiro |
| `moodle-external-api-development` | Custom external web service APIs for Moodle LMS |

### 🧪 Testing & Quality
Ship with confidence.

| Skill | Description |
|-------|-------------|
| `test-driven-development` | TDD workflow: write tests first |
| `tdd-workflow` | Test-driven development lifecycle |
| `systematic-debugging` | Debug methodically, not randomly |
| `playwright-skill` | E2E testing with Playwright |
| `webapp-testing` | Web application testing strategies |
| `testing-patterns` | Testing patterns and anti-patterns |
| `code-review-checklist` | Comprehensive code review guidelines |
| `production-code-audit` | Audit production code for issues |
| `performance-profiling` | Performance profiling and optimization |
| `lint-and-validate` | Linting and validation pipelines |
| `test-fixing` | Systematic test failure grouping and fixing |
| `receiving-code-review` | Handling and verifying code review feedback rigorously |
| `requesting-code-review` | Pre-merge verification and code review requests |
| `verification-before-completion` | Pre-completion verification commands and checks |

### 🔒 Security & Penetration Testing
Find vulnerabilities before attackers do.

| Skill | Description |
|-------|-------------|
| `ethical-hacking-methodology` | Complete penetration testing lifecycle |
| `burp-suite-testing` | Web app security testing with Burp Suite |
| `sql-injection-testing` | SQL injection detection and prevention |
| `xss-html-injection` | XSS and HTML injection testing |
| `api-fuzzing-bug-bounty` | API fuzzing for bug bounty hunting |
| `metasploit-framework` | Metasploit exploitation framework |
| `red-team-tactics` | Red team attack methodologies |
| `red-team-tools` | Offensive security tool arsenal |
| `vulnerability-scanner` | Automated vulnerability scanning |
| `pentest-checklist` | Penetration testing checklists |
| `pentest-commands` | Essential pentest command reference |
| `active-directory-attacks` | Active Directory attack vectors |
| `cloud-penetration-testing` | Cloud infrastructure security testing |
| `aws-penetration-testing` | AWS-specific penetration testing |
| `linux-privilege-escalation` | Linux privilege escalation techniques |
| `privilege-escalation-methods` | Windows & Linux privilege escalation methods |
| `wireshark-analysis` | Network traffic analysis with Wireshark |
| `shodan-reconnaissance` | Internet-wide scanning with Shodan |
| `scanning-tools` | Security scanning tool reference |
| `smtp-penetration-testing` | SMTP service security testing |
| `ssh-penetration-testing` | SSH service security testing |
| `wordpress-penetration-testing` | WordPress security testing |
| `api-security-best-practices` | API auth, rate limiting, and input validation security |
| `broken-authentication` | Authentication and session management security testing |
| `cc-skill-security-review` | Security review for auth, secrets, APIs, and payments |
| `file-path-traversal` | Directory traversal vulnerability testing |
| `html-injection-testing` | HTML injection testing and payload analysis |
| `idor-testing` | Insecure Direct Object Reference (IDOR) and access control testing |
| `network-101` | HTTP/HTTPS, SNMP, SMB, and network service testing |
| `sqlmap-database-pentesting` | Automated SQL injection testing with SQLMap |
| `top-web-vulnerabilities` | Top 100 web application vulnerabilities reference |

### 🤖 AI & Agents
Build and orchestrate AI systems.

| Skill | Description |
|-------|-------------|
| `ai-agents-architect` | Design multi-agent AI systems |
| `autonomous-agents` | Autonomous agent patterns |
| `autonomous-agent-patterns` | Agent autonomy design patterns |
| `agent-manager-skill` | Manage multiple CLI agents via tmux |
| `agent-evaluation` | Evaluate and benchmark AI agents |
| `agent-memory-systems` | Agent memory and context management |
| `agent-memory-mcp` | MCP-based agent memory |
| `agent-tool-builder` | Build custom tools for AI agents |
| `computer-use-agents` | Computer-use agent development |
| `crewai` | CrewAI multi-agent orchestration |
| `langgraph` | LangGraph agent workflows |
| `voice-agents` | Voice-powered AI agents |
| `voice-ai-development` | Voice AI application development |
| `prompt-engineer` | Prompt engineering techniques |
| `prompt-engineering` | Advanced prompt design |
| `prompt-library` | Reusable prompt templates |
| `prompt-caching` | Prompt caching strategies |
| `rag-engineer` | RAG pipeline design |
| `rag-implementation` | RAG implementation patterns |
| `llm-app-patterns` | LLM application design patterns |
| `langfuse` | LLM observability with Langfuse |
| `research-engineer` | AI research engineering |
| `behavioral-modes` | Adaptive AI operational modes (brainstorm, debug, review, ship) |
| `blockrun` | External model access (image generation, Grok, GPT, real-time X) |
| `claude-code-guide` | Master guide for Claude Code configuration and prompting |
| `context-window-management` | Summarization, trimming, and preventing context rot |
| `conversation-memory` | Short-term, long-term, and entity-based conversation memory |
| `loki-mode` | Multi-agent autonomous startup system workflow |
| `using-superpowers` | Skill discovery and activation protocol for conversations |
| `cc-skill-continuous-learning` | Continuous learning workflow patterns for AI agents |
| `cc-skill-project-guidelines-example` | Example project guidelines skill template |
| `cc-skill-strategic-compact` | Strategic context compaction patterns |

### 📋 Planning & Workflow
Plan before you build.

| Skill | Description |
|-------|-------------|
| `brainstorming` | Brainstorm and design before coding |
| `writing-plans` | Write detailed implementation plans |
| `plan-writing` | Structured plan authoring |
| `planning-with-files` | File-based planning (Manus-style) |
| `executing-plans` | Execute plans with checkpoints |
| `concise-planning` | Lightweight planning for small tasks |
| `kaizen` | Continuous improvement methodology |
| `workflow-automation` | Automate repetitive workflows |
| `zapier-make-patterns` | Zapier & Make automation patterns |
| `using-git-worktrees` | Parallel work with Git worktrees |
| `dispatching-parallel-agents` | Fan out tasks to multiple agents |
| `parallel-agents` | Parallel agent coordination |
| `subagent-driven-development` | Coordinated multi-agent development |
| `address-github-comments` | Address GitHub PR review and issue comments via `gh` CLI |
| `finishing-a-development-branch` | Structured branch integration and completion workflow |

### 📄 Documents & Office
Create and manipulate documents programmatically.

| Skill | Description |
|-------|-------------|
| `docx` | Create, edit, and analyze Word documents |
| `xlsx` | Work with Excel spreadsheets |
| `pptx` | Create and modify PowerPoint files |
| `pdf` | PDF manipulation and form filling |
| `doc-coauthoring` | Collaborative document authoring |
| `documentation-templates` | Documentation template library |
| `internal-comms` | Internal company communications and status reports |
| `brand-guidelines` | Brand colors, typography, and visual styling |
| `copy-editing` | Copy editing and proofreading |
| `copywriting` | Marketing copywriting |

### ☁️ Cloud & DevOps
Deploy and scale applications.

| Skill | Description |
|-------|-------------|
| `docker-expert` | Docker containers and orchestration |
| `aws-serverless` | AWS Lambda and serverless patterns |
| `azure-functions` | Azure Functions development |
| `gcp-cloud-run` | Google Cloud Run deployment |
| `firebase` | Firebase full-stack development |
| `vercel-deployment` | Vercel deployment strategies |
| `server-management` | Server administration |
| `deployment-procedures` | Deployment checklists and procedures |
| `github-workflow-automation` | GitHub Actions CI/CD |

### 💰 Business & SaaS
Build, launch, and grow products.

| Skill | Description |
|-------|-------------|
| `stripe-integration` | Payments, subscriptions, billing, webhooks |
| `micro-saas-launcher` | Launch a micro-SaaS from zero |
| `app-store-optimization` | App Store & Play Store optimization |
| `pricing-strategy` | Pricing models and strategies |
| `launch-strategy` | Product launch playbooks |
| `free-tool-strategy` | Free tool marketing strategy |
| `referral-program` | Referral and growth programs |
| `competitor-alternatives` | Competitor analysis frameworks |
| `product-manager-toolkit` | Product management tools and frameworks |
| `ai-product` | AI product development |
| `ai-wrapper-product` | Build AI wrapper products |
| `notion-template-business` | Notion template business |

### 📈 Marketing & SEO
Acquire and convert users.

| Skill | Description |
|-------|-------------|
| `seo-fundamentals` | SEO foundations and best practices |
| `geo-fundamentals` | Generative Engine Optimization (GEO) for AI search engines |
| `seo-audit` | Complete SEO audit methodology |
| `programmatic-seo` | Programmatic SEO at scale |
| `schema-markup` | Structured data and rich snippets |
| `analytics-tracking` | Analytics setup and tracking |
| `paid-ads` | Paid advertising strategies |
| `social-content` | Social media content creation |
| `content-creator` | Content creation workflows |
| `marketing-ideas` | Marketing ideation framework |
| `marketing-psychology` | Psychology-driven marketing |
| `email-sequence` | Email sequence design |
| `email-systems` | Email infrastructure and deliverability |

### 🔧 CRO & Growth
Optimize every step of the funnel.

| Skill | Description |
|-------|-------------|
| `page-cro` | Landing page conversion optimization |
| `form-cro` | Form conversion optimization |
| `popup-cro` | Popup conversion optimization |
| `signup-flow-cro` | Signup flow optimization |
| `onboarding-cro` | User onboarding optimization |
| `paywall-upgrade-cro` | Paywall and upgrade flow optimization |
| `ab-test-setup` | A/B testing setup and analysis |

### 🔌 Integrations & APIs
Connect everything together.

| Skill | Description |
|-------|-------------|
| `algolia-search` | Algolia search implementation |
| `clerk-auth` | Clerk authentication setup |
| `hubspot-integration` | HubSpot CRM integration |
| `plaid-fintech` | Plaid financial data integration |
| `segment-cdp` | Segment customer data platform |
| `twilio-communications` | Twilio SMS, voice, and messaging |
| `salesforce-development` | Salesforce development |
| `shopify-development` | Shopify theme and app development |
| `shopify-apps` | Shopify app development |
| `inngest` | Inngest event-driven functions |
| `trigger-dev` | Trigger.dev background jobs |
| `bullmq-specialist` | BullMQ job queue management |
| `upstash-qstash` | Upstash QStash messaging |
| `neon-postgres` | Neon serverless Postgres |
| `nextjs-supabase-auth` | Next.js + Supabase authentication |

### 🛠️ Tooling & Misc
Specialized utilities and helpers.

| Skill | Description |
|-------|-------------|
| `git-pushing` | Git commit best practices |
| `bash-linux` | Bash scripting and Linux commands |
| `linux-shell-scripting` | Advanced shell scripting |
| `powershell-windows` | PowerShell scripting for Windows |
| `browser-automation` | Browser automation patterns |
| `browser-extension-builder` | Build browser extensions |
| `discord-bot-architect` | Discord bot development |
| `slack-bot-builder` | Slack bot development |
| `telegram-bot-builder` | Telegram bot development |
| `telegram-mini-app` | Telegram Mini App development |
| `mcp-builder` | Build MCP (Model Context Protocol) servers |
| `skill-creator` | Create new skills |
| `skill-developer` | Advanced skill development |
| `writing-skills` | Skill authoring tools and validation |
| `file-organizer` | File organization automation |
| `i18n-localization` | Internationalization and localization |
| `remotion-best-practices` | Remotion video rendering |
| `game-development` | Game development patterns |
| `mobile-design` | Mobile-first design patterns |
| `notebooklm` | Google NotebookLM integration |
| `viral-generator-builder` | Build viral content generators |
| `personal-tool-builder` | Build custom personal CLI tools and utilities |

---

## 💡 Popular Skills to Start With

| You want to... | Use this skill |
|----------------|---------------|
| 🎨 Design a beautiful UI | `@ui-ux-pro-max` |
| 🧪 Write tests first | `@test-driven-development` |
| 🔒 Test security | `@ethical-hacking-methodology` |
| 💳 Add payments | `@stripe-integration` |
| 📝 Plan before coding | `@brainstorming` |
| 🐛 Fix bugs systematically | `@systematic-debugging` |
| ⚛️ Build with React | `@react-best-practices` |
| 🤖 Build AI agents | `@ai-agents-architect` |
| 📄 Generate documents | `@docx` or `@pdf` |
| 🚀 Deploy to production | `@vercel-deployment` |

---

## 🔍 Finding Skills

```bash
# List all skills
ls skills-database/

# Search by keyword
ls skills-database/ | grep "security"

# Read a skill's description
head -5 skills-database/skill-name/SKILL.md
```

---

## ✍️ Creating Your Own Skill

Each skill is just a folder with a `SKILL.md` file:

```markdown
---
name: my-awesome-skill
description: "What this skill does and when to use it"
---

# My Awesome Skill

## When to Use
- Use when [scenario 1]
- Use when [scenario 2]

## Instructions
[Step-by-step guide for the AI agent]

## Examples
[Code examples and usage patterns]
```

> **Pro tip:** Use the `@skill-creator` skill to auto-generate new skills!

---

## 🤝 Contributing

Contributions are welcome! To add a new skill:

1. Fork this repository
2. Create a new folder with your skill name (use `kebab-case`)
3. Add a `SKILL.md` with YAML frontmatter (`name`, `description`)
4. Add any supporting scripts, examples, or resources
5. Submit a Pull Request

**Guidelines:**
- One skill per folder
- Keep `SKILL.md` focused and actionable
- Include real-world examples when possible
- Test your skill with an actual AI agent before submitting

---

## 📜 License

This repository aggregates skills from multiple sources. Each skill may carry its own license (check individual folders for `LICENSE.txt`). Skills without an explicit license are shared for educational and personal use.

---

## 🌟 Acknowledgments

This collection includes skills from the community, including contributions from:
- [Anthropic](https://github.com/anthropics) — Official Claude skills
- [UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) — Design intelligence
- [Vibeship](https://github.com/vibeship) — SaaS and integration skills
- [zebbern](https://github.com/zebbern) — Security and penetration testing
- And many more community contributors

---

<p align="center">
  <b>Find the right skill. Load it. Build faster.</b><br>
  <sub>⭐ Star this repo if you find it useful!</sub>
</p>
