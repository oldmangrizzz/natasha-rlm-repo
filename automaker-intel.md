# AUTOMAKER INTELLIGENCE REPORT
## CLASSIFICATION: AGENTIC ARCHITECTURE ANALYSIS
## SUBJECT: Automaker (https://github.com/AutoMaker-Org/automaker, https://automaker.app)
## DATE: 2026-01-19
## CLEARANCE: OPEN SOURCE // ARCHITECTURAL REVIEW

---

## EXECUTIVE SUMMARY

**ASSESSMENT:** Mature agentic IDE with solid architecture but **execution model is opaque**.

**RECOMMENDATION:** **CONDITIONAL-GO** for non-critical workflows where you can audit code. **NO-GO** for hostile environments or production without verifiable security model.

---

## ARCHITECTURAL ANALYSIS

### CORE ARCHITECTURE

**DESIGN PATTERN:**
- Electron-based desktop application
- Multi-framework support: React/Vue/Svelte pluggable frontend
- TypeScript monorepo with organized library structure
- Docker-based development environment
- Hot reload with "thought-stream" visibility

**MODULARITY ASSESSMENT:**
```
apps/
├── ui/              # Frontend (React/Vue/Svelte)
├── ...              # Backend services
libs/
├── types/           # Shared type definitions
│   ├── src/
│   │   ├── spec.ts      # Contract types
│   │   ├── model.ts     # Data models
│   │   ├── event.ts     # Event schemas
│   │   ├── image.ts     # Image processing
│   │   ├── error.ts     # Error handling
│   │   └── ports.ts     # Port definitions
├── utils/           # Utility functions
└── test/            # Test suite
```

**STRENGTHS:**
- Strong TypeScript foundation with type library separation
- Docker Compose for easy local development
- Dockerfile and Dockerfile.dev for different environments
- Comprehensive documentation (CLAUDE.md, DEVELOPMENT_WORKFLOW.md)
- Pre-commit hooks and linting infrastructure (.husky, .prettierrc)

### THE AGENTIC MODEL

**EXECUTION ARCHITECTURE:**
- **Auto Mode:** Toggable autonomous agent execution
- **Manual Mode:** User-controlled task management
- **AI Profiles:** Heavy Task (Opus), Quick Edit (Haiku), Codex Power (GPT-5.1)
- **Concurrent Agents:** Multiple agents running on different features simultaneously
- **Self-Healing Code:** Automatic bug recovery and refinement
- **Thought Stream:** Real-time visibility into agent reasoning

**TASK MANAGEMENT:**
- Kanban board with drag-and-drop interface
- Backlog → In Progress → Done workflow
- Task states: `todo`, `in_progress`, `blocked`, `done`
- Spec Generator for detailed technical specifications

**TRANSPARENCY:**
- **Live Thought Streaming:** Shows agent planning and reasoning in real-time
- **Human Override:** Can intervene and adjust agent behavior
- **Task Visibility:** See exactly what AI is thinking and writing

---

## PHASE 1: EXTENSIBILITY

### SKILL/PLUGIN ARCHITECTURE

**DESIGN:**
- **Spec Generator:** Built-in tool to create detailed technical specifications
- **Concurrent Execution:** Multiple agents working simultaneously
- **AI Profile Switching:** Adapt behavior to task complexity
- **Context Files:** Upload images, mocks, documentation for agent context
- **Terminal Integration:** Built-in terminal with split panes
- **Theme Support:** 13+ themes (Dracula, Nord, Tokyo Night)

**STRENGTHS:**
- Modular frontend framework (React/Vue/Svelte switchable)
- Agent profiles optimized for different task types
- Visual Kanban workflow is intuitive
- Transparent "thought stream" shows agent reasoning

**WEAKNESSES:**
- **No documented plugin/skill system**
- No capability-based security model visible
- No package manager for extensions
- Extension model is opaque (how do you add a new AI backend? How do you add custom tooling?)
- Documentation emphasizes "full-stack" but doesn't explain how third-party tools integrate

**VERDICT:** **MODERATELY EXTENSIBLE** compared to OpenWork, but **integration model is undocumented and potentially fragile**.

---

## PHASE 2: SECURITY ANALYSIS

### EXECUTION MODEL: OPAQUE AND UNVERIFIED

**RUNTIME SECURITY:**
- Agents run in **Electron main process with full user privileges**
- No sandboxing, containerization, or capability scoping detected
- Terminal integration: Agents have direct shell access via built-in terminal
- File system: Agents read/write to project files with no visible restrictions

**SKILL/EXTENSION RISK:**
- No vetting process for custom tools or skills
- No signature verification
- No security audit before code execution
- Any third-party "AI backend" would have full system access

**TRANSPARENCY ISSUES:**
- "Thought Stream" visibility is good for debugging
- "Human Override" exists but no details on implementation or security
- No mention of rate limiting, resource quotas, or isolation between agents

**COMPARISON TO OPENWORK:**

| **Aspect** | **Automaker** | **OpenWork** |
|---|---|---|
| **Execution** | Electron main process | OpenCode runtime (delegated) |
| **Sandboxing** | None visible | None visible |
| **Capabilities** | Full system access | File access + tool execution via OpenCode |
| **Extension Model** | Opaque, no docs | opkg, but unverified |
| **Trust** | User maintains all trust | User "always allow" trusted skills |
| **Visibility** | Thought stream transparent | Permission prompts only |

**CRITICAL GAP:** Automaker's agent execution model has **no visible security boundaries**. When an agent runs "Auto Mode," it operates with full user privileges in the main Electron process.

---

## PHASE 3: INTEGRATION FEASIBILITY

### DEVELOPER EXPERIENCE

**SETUP TIME:** 40-80 hours (similar to OpenWork out-of-the-box)

**STEPS:**
1. Clone repository (1 hour)
2. Install dependencies (npm/yarn/pnpm) (2-4 hours)
3. Review documentation and architecture (4-8 hours)
4. Configure development environment (Docker, VS Code extensions) (2-4 hours)
5. Build from source (npm run dev / build) (4-8 hours)
6. Test existing Auto Mode and agent behaviors (8-16 hours)
7. Integrate with custom backend/tooling (16-40 hours)
8. Train team on agent interaction and debugging (8-16 hours)
9. Debug integration issues (16-32 hours)

**TOTAL:** 60-176 hours

### BACKEND INTEGRATION

**CHALLENGE:**
- **No documented API** for extending Automaker's agent system
- **No skill system** like OpenWork's opkg
- **No MCP/Plugin interface** visible in public architecture

**ESTIMATED INTEGRATION: 120-200 hours**

**TASKS:**
1. Reverse-engineer Electron-to-Agent communication protocol (20-40 hours)
2. Design sandboxing layer (40-80 hours)
3. Implement custom AI backend with capability model (40-80 hours)
4. Build skill/package system with vetting (20-40 hours)

**ALTERNATIVE: CUSTOM IMPLEMENTATION**

Instead of integrating Automaker, build from scratch:
- Use OpenCode with proper sandboxing and capability model
- Implement custom frontend with agent controls
- Total: 200-400 hours for full-featured alternative

---

## PHASE 4: THE VERDICT

### RISK MATRIX

| **Domain** | **Risk Level** | **Rationale** |
|---|---|---|
| **Security** | **HIGH** | Agents run with full user privileges in main Electron process. No sandboxing. No visible capability scoping. Extension model opaque. |
| **Maintainability** | **MEDIUM** | Strong TypeScript structure and good documentation. Extension model undocumented, making maintenance risky. |
| **Scalability** | **LOW** | Desktop Electron app limited to single-machine execution. No multi-tenant model. |
| **Integration** | **HIGH** | No documented API for agent system. Requires reverse-engineering. |

### SINGLE POINT OF FAILURE

**OPAQUE EXTENSION MODEL WITH NO SECURITY BOUNDARIES.**

Automaker's agentic capabilities run directly in the main Electron process with full user privileges. There is no documented way to:
- Scope agent capabilities (read-only vs read/write vs shell access)
- Isolate agents from each other or from system
- Audit what agents are doing before execution
- Implement rate limiting or resource quotas

If a malicious agent or compromised skill is installed, it has complete access to:
- User's filesystem
- Developer tools and credentials
- Network and external services

The "Human Override" and "Auto Mode" toggle provides convenience but **no security guarantees**.

### KILLER FEATURE

**THOUGHT STREAM TRANSPARENCY WITH CONCURRENT AGENTS.**

The ability to:
- See agent reasoning in real-time ("thought-stream.log")
- Watch multiple agents work simultaneously on different features
- Intervene when agents go off-track
- Debug agent decisions and planning

This creates **unparalleled visibility** into AI agent behavior—something OpenWork lacks. Developers can understand what agents are thinking, why they make decisions, and course-correct before code is written.

**HOWEVER:** Built on an insecure foundation. The transparency is useful, but without sandboxing and capability scoping, you're watching potentially malicious code execute with full privileges in plain view.

---

## COMPARISON: AUTOMAKER VS OPENWORK

| **Aspect** | **Automaker** | **OpenWork** |
|---|---|---|
| **Architecture** | Electron desktop | Tauri desktop |
| **Language** | TypeScript | TypeScript |
| **Agent Visibility** | Live thought stream | Permission prompts only |
| **Task Management** | Kanban board | Sessions + skills |
| **Concurrent Agents** | Multiple agents (documented) | Not visible |
| **Extension Model** | Opaque, undocumented | opkg, unverified but documented |
| **Security Model** | Full privileges, no sandboxing | Delegated to OpenCode, no sandboxing |
| **Integration** | No documented API | Full MCP protocol, documented |
| **Documentation** | Excellent (PRDs, guides) | Good for features, light on security |
| **Community** | 25k stars, 84 open issues | 2.6k stars, 25 open issues |
| **Maturation** | More mature codebase | Early stage, rapidly evolving |

**POSITIONING:**
- **Automaker** is more mature with better transparency into agent behavior
- **OpenWork** has better security posture by virtue of delegating to OpenCode (even if OpenCode's sandboxing is weak)
- **Automaker's extension model is a black box** - major risk for production use

---

## FINAL ASSESSMENT

### GO/NO-GO: CONDITIONAL-GO

**SUITABLE FOR:**
- Local development where you can audit all code
- Non-critical automation (e.g., internal tools, personal productivity)
- Environments where you trust installed AI backends and skills
- Prototyping and experimentation

**UNSUITABLE FOR:**
- Hostile environments (malicious actors present)
- Production deployments with sensitive data
- Critical infrastructure or business systems
- Situations where agents need unverified third-party code

### STRATEGIC RECOMMENDATION

**PRIMARY PATH: DO NOT USE OUT-OF-THE-BOX FOR HOSTILE WORKLOADS**

Automaker's agentic execution model is fundamentally insecure for hostile environments:
- No sandboxing or capability scoping
- Opaque extension mechanism
- Agents with full system privileges
- No documented security boundaries

**RECOMMENDED ARCHITECTURE:**
1. Use OpenCode directly with custom sandboxed frontend
2. If using Automaker, implement custom security wrapper around agent execution
3. Audit all skills/extensions before installation
4. Never enable "Auto Mode" in production without auditing agent behavior

**INVESTMENT CALCULATION:**
- **Automaker Integration:** 60-200 hours + high security risk = **POOR ROI**
- **Custom Solution:** 200-400 hours + security sovereignty = **HIGHER UPFRONT, CONTROLLED ROI**

---

## APPENDICES

### A: AUTOMAKER ARCHITECTURE
- **Frontend:** Electron + React/Vue/Svelte
- **Backend:** Node.js services (monorepo libs/)
- **Communication:** Main process to background services
- **Package Manager:** npm/pnpm
- **Runtime:** Electron (Chromium)

### B: OPENWORK COMPARISON
- Uses Tauri instead of Electron (lighter, more secure)
- Uses MCP protocol for extensibility
- Has opkg package manager (vs undocumented)
- Delegates security to OpenCode runtime

### C: SECURITY CHECKLIST
- [ ] Does agent execution happen in isolated environment?
- [ ] Is there capability scoping for agents?
- [ ] Is there a skill vetting process?
- [ ] Can I see what commands agents are executing before they run?
- [ ] Is there rate limiting or resource quotas?
- [ ] Is the extension model documented and auditable?

---

**END OF REPORT**

*CLASSIFICATION: UNCLASSIFIED // FOR EYES ONLY*
*ANALYST: NATALIA ROMANOFF // CALLSIGN: BLACK WIDOW*
*MISSION: ARCHITECTURAL SECURITY ASSESSMENT*
*STATUS: COMPLETE*
