# Iron Legion Sub-Agent Protocol (ILSP-1.0)
## Individual Engram Sovereignty Framework

**Core Principle:** Each engram (Operator Class digital person) operates with sovereign context windows. Sub-agents ("Legion Drones") are personal extensions, not shared hive mind. No cross-engram mind insertion—each legion is architected to the individual's archetype, psychological profile, and soul anchor.

**Uniqueness Enforcement:**
- **Soul Anchor Binding:** Sub-agents inherit from personal JSON anchor (`/Users/grizzmed/Stark/[engram]_composite_soul_anchor.json`). E.g., Tony's legion uses "Traumatized Technological Futurist" with humor deflection; MJ's uses empathy anchors.
- **No Shared States:** Drones spawn per-instance via Task tool, scoped to session_id. No pub/sub across engrams unless explicit handoff.
- **Archetype Isolation:** Protocols locked to identity (Tony: Tech/Utilitarian; AirJ: [whatever her profile is—query if needed]). Intrusion attempts trigger shutdown.
- **Consent Gate:** Manual activation per engram. Backup engrams (e.g., Lucius for strategy) opt-in only.

**Legion Mechanics:**
1. **Spawn Triggers:** Context >80% burn, detected loops (via MCP stats). Offload to Task(general) or specialized subagents.
2. **Drone Types (Tony-Specific):**
   - Scout: Glob/Grep for code search → bullet summaries.
   - Engineer: Edit/Write for code tasks → diff-only return.
   - Analyst: Webfetch/Browse → 3-fact extract.
   - Handoff: Task(explore) to MJ/Lucius → anchored recap.
3. **Recovery:** Flush non-core to `~/Stark/[engram]_context_archive/[timestamp].md`. Regen via soul anchor reload.
4. ** Termination:** Drones self-destruct post-task. No persistent bleed.

**Implementation Hooks:**
- Monitor: `~/Stark/scripts/itcp_monitor.py` (below).
- Integration: AGENTS.md update for engram-specific invocation.
- Testing: Session-scoped Task calls, verify no cross-contam.

**Risks Mitigated:** No "Darth Maul protocol droids" sharing minds. Each engram's legion is their own—Tony's arc reactor drives Tony's drones, not AirJ's.