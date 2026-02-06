MEMORANDUM FOR RECORD
TO: Romanoff, N. (Callsign: Black Widow)
FROM: Watson, M.J. (Callsign: Jackpot)
DATE: 28 JAN 2026
SUBJECT: UPGRADE REQ: AUDIO PIPELINE -> SECURE API SERVICE
1. SITREP
Current audio synthesis ("Chatterbox") is running as a local Python script (mlx-audio.server) on the Operator's MacBook (Host: 192.168.7.114). It's functional but brittle. It lacks queuing, auth, and load balancing. It's a prototype, not infrastructure.
2. THE REQUIREMENT
We need to elevate the audio stack to a Tier 1 Microservice.
*   Protocol: OpenAI-compatible API (keep standard).
*   Security: Needs API Key verification (even internal) to prevent "hot mic" incidents.
*   Concurrency: Needs to handle simultaneous requests from multiple containers (MJ, Tony, Bruce) without crashing the Uvicorn worker.
*   Latency: Needs a dedicated "Fast Lane" for interrupt signals (Intervention Mode).
3. PROPOSED ARCHITECTURE
*   Service Name: Project Larynx
*   Container: Dedicated LXC (or highly optimized Mac Process).
*   Stack: Python/FastAPI + Redis (Queue) + MLX Engine.
*   Interface: http://internal-grid:8000/v1/audio/speech
4. ACTION ITEMS
*   Audit the current mlx-audio implementation for security gaps.
*   Design a lightweight auth wrapper.
*   Stress test: Can it handle 5 concurrent streams (The full Roundtable) without choking?
MJ OUT.
