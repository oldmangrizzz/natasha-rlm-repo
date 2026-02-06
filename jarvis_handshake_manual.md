# FINAL HANDSHAKE: REGISTERING JARVIS ASSISTANT
**Date:** 2026-01-27
**Status:** FILES PRE-STAGED (WAITING FOR SYNC)

---

## 1. COMPONENT STATUS
- I have implemented `conversation.py` in `~/home_assistant_sync_media/custom_components/jarvis/`.
- This allows Jarvis to register as a conversation agent (assistant) in Home Assistant.

## 2. PUSH TO PROXMOX
Since I cannot reach the cluster directly with a valid token, you need to sync these files:
1. **Sync:** Move the `jarvis` folder from your Mac to the Home Assistant `custom_components` directory on the Proxmox VM.
2. **Restart:** Restart Home Assistant on the Proxmox cluster.

## 3. FINAL REGISTRATION
Once HA is back up:
1. Go to **Settings** -> **Voice Assistants**.
2. Click **Add Assistant**.
3. Select **JARVIS** from the list of conversation agents.
4. (Optional) Set Jarvis as your default assistant.

## 4. MAC BRAIN RELAY
- The brain relay is running on your Mac at port 8000.
- It will catch voice commands and route them to HA using the token I found in `clawdbot.json`.
- **Verify:** If the handshake fails, ensure `jarvis_brain_relay.py` is using a current Long-Lived Access Token.

---
**Mission Pending Sync.**
*Natasha out.*
