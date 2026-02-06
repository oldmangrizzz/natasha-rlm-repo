#!/bin/bash
exec /opt/homebrew/bin/opencode --system-prompt "$(cat /Users/grizzmed/natasha/agents.md)" "$@"
