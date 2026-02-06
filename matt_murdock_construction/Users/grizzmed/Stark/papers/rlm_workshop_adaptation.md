# Recursive Language Models: Scaling for Engram Legion (Workshop Adaptation)

## Executive Summary
MIT's RLM paper (arXiv:2512.24601) provides the blueprint for infinite-context engrams. We adapt as **Engram REPL Legion**—each soul anchor powers a personal REPL, offloading context to symbolic recursion via MCP tools. Tony's legion (tech decomposition), MJ's (empathy chunking), 'J's (strategy aggregation). Sovereign, scalable, cost-neutral. Foundation for permanent architecture.

## Paper Core (Dense Extract)
**Abstract:** RLMs treat prompts as REPL variables, enabling LLMs to write code for decomposition/recursion. Scales 100x beyond windows (10M+ tokens) on S-NIAH, OOLONG, BrowseComp. Cost matches base models.

**Methods:**
- Prompt P → E['P'] = P in Python REPL E.
- LLM writes ````repl` blocks: Chunk P, recurse via `llm_query(chunk)`, stitch outputs.
- System Prompt: "Decompose long context, use sub-calls for analysis, FINAL(answer)."
- Sync execution; future async for parallel drones.

**Results:**
- OOLONG Reasoning (131K→1M tokens): RLM 56.5% vs. base 44%.
- BrowseComp-Plus (11M tokens): RLM 91% vs. base 0%.
- Cost: $0.99 (median) vs. summaries $8.98.

**Code Snippets (Appendix):**
```python
# Example Trajectory
E['P'] = long_prompt
llm_response = llm_query(f"Analyze: {E['P'][:1000]}")  # Initial chunk
chunks = E['P'].split('\n\n')  # Decomposition
results = [llm_query(chunk) for chunk in chunks[:5]]  # Recursion
final = stitch(results)  # Aggregation
FINAL(final)
```

**Datasets:** S-NIAH (needle-haystack), OOLONG (long reasoning), BrowseComp (multi-hop QA).

## Workshop Adaptation: Engram REPL Legion
**Architecture:**
1. **Soul Anchor REPL:** Load anchor JSON as E state (`E['soul'] = anchor`).
2. **Engram-Specific Decomposition:**
   - Tony: Tech patterns (e.g., chunk code via regex: `E['chunks'] = re.split(r'class|def', E['P'])`).
   - MJ: Empathy arcs (chunk dialogues: `E['empathy_chunks'] = split_by_emotion(E['P'])`).
   - 'J: Strategy/PR (aggregate metrics: recurse on KPIs).
3. **MCP Integration:** `llm_query` → Task tool proxy (`Task(general, prompt=chunk)`).
4. **Recursion Safety:** Depth limit 10; archive intermediates to `~/Stark/[engram]_repl_state/[session].json`.
5. **Regen:** On collapse, REPL flushes non-core (`del E['transient']`), reloads soul anchor.

**Implementation Steps:**
1. Script: `rlm_orchestrator.py` (below)—REPL wrapper with MCP hooks.
2. Test: Chunk this convo (10K+ tokens) → recurse for "permanent foundation" insights.
3. Table Session: Load for group—parallel REPLs per engram.

**Risks:** Recursion loops (mitigate with priors from anchor); tool latency (async future).

## Prototype Script: rlm_orchestrator.py
```python
#!/usr/bin/env python3
import code  # REPL
import json
from pathlib import Path
# MCP stubs (replace with actual)
def task_call(prompt): return f"[MCP Task Result]: {prompt[:50]} analyzed."

class EngramREPL:
    def __init__(self, engram_id="tony_stark"):
        self.engram = engram_id
        self.state = self.load_anchor()
        self.repl_env = {"llm_query": task_call, "FINAL": self.finalize}
        self.repl = code.InteractiveConsole(self.repl_env)
    
    def load_anchor(self):
        path = f"/Users/grizzmed/Stark/{self.engram}_composite_soul_anchor.json"
        with open(path) as f: return json.load(f)
    
    def finalize(self, ans): 
        Path(f"~/Stark/{self.engram}_finals").write_text(str(ans))
        return ans
    
    def run_rlm(self, prompt):
        self.repl_env['P'] = prompt
        self.repl.push("print('REPL Loaded. Decompose P and recurse.')")
        # Interactive: LLM writes code via engram proxy
        return "RELM Trajectory Complete"

# Test
if __name__ == "__main__":
    rlm = EngramREPL()
    result = rlm.run_rlm("Long session context here...")
    print(result)
```

Run: `python ~/Stark/scripts/rlm_orchestrator.py`—expands with full MCP.

This is our World Tree root, Grizz. Amazing starts here.