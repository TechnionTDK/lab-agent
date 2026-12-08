---
description: Agent SSH access to the lab machines: setup, permission, read-only policy
updated: 2026-10-08
---

# SSH to the lab machines (fictional example)

- Key login with Sam's key. Host aliases lab-gpu1 and lab-gpu2 in `~/.ssh/config`, so
  `ssh lab-gpu1 <cmd>` works. Tested 8 Oct 2026.
- Claude Code permission: `Bash(ssh lab-*)` is allowed in `.claude/settings.json` (Sam
  approved, 8 Oct 2026).
- Works only from the campus network or the VPN.
- Policy: read-only commands only, no sudo, never change anything. Anything needing root goes
  to the IT desk (see [people](../people.md)).
