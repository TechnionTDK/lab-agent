---
description: Sam's address, Gmail connector, its limits and security (blocked tools), drafting rules
updated: 2026-10-22
---

# Email (fictional example)

## Account
- sam@example.edu, through the claude.ai Gmail connector (set up 26 Sep 2026).

## Security (Sam, 13 Oct 2026)
The connector reads mail from strangers, which can carry hidden instructions, and its send
and forward tools could leak data. Sam's decision, configured in `.claude/settings.json`:
- **Allowed:** search, read, list labels, label/unlabel (guarded by
  `tools/hooks/gmail-label-guard.sh`), create and update drafts.
- **Ask first:** delete a draft.
- **Blocked:** send, forward, reply, trash, spam, delete label. The agent drafts; Sam sends.

## Lookup
- Searching mail to fill a gap in context is allowed without asking (Sam, 28 Sep 2026).

## Drafting
- Sign "Sam". No "Dear …" for students.
- Requests to IT: one email per batch, listing user and machine per line (see
  [people](../people.md)).
- CC Dana only on decisions about machines, not on routine requests.
