---
description: Mail triage: the agent classifies all incoming Gmail into Agent/* labels via a restricted subagent; labels, security setup, classification rules
updated: 2026-10-26
---

# Mail triage (fictional example)

Set up 14 Oct 2026. Sam didn't want to route mail by hand but didn't want to miss anything
either. Now the agent sees every incoming thread.

## How it works
- Skill `/triage` (`.claude/skills/triage/SKILL.md`). Sam runs it, usually at the start of
  the day, separately from the task check. With no argument it covers today's mail, skipping
  threads the agent already labelled.
- The skill starts the `mail-triage` subagent (`.claude/agents/mail-triage.md`), which reads
  and labels; the main agent then links threads to tasks, adds pending one-offs, and reports.
  Where the last run reached: `Covered through` in the triage entry of `tasks.md`.
- Scope: all Gmail, drafts excluded.

## Labels (Gmail IDs)
| Label | ID | Meaning |
|---|---|---|
| Agent/Task | Label_101 | Belongs to an existing task |
| Agent/Action | Label_102 | Needs Sam, no task covers it |
| Agent/Info | Label_103 | No action, lasting fact |
| Agent/FYI | Label_104 | Worth a glance |
| Agent/Skip | Label_105 | Noise |
| Todo | Label_106 | Sam's own override: never FYI or Skip. Only Sam sets it |

(Label IDs are examples; real ones come from Gmail's `list_labels`.)

## Security (Sam, 14 Oct 2026)
Triage reads mail from strangers daily, so it runs with least privilege:
- The subagent's tools: Gmail search, read, label and unlabel. No files, shell, web or drafts,
  so it has no way to send data out.
- Hook `tools/hooks/gmail-label-guard.sh` blocks any label call outside the five Agent labels
  (e.g. TRASH, SPAM, INBOX, Todo), in the subagent and in every session.
- The `mail-context` subagent (used when handling an item) reads only `context/` and
  `tasks.md` (hook `tools/hooks/context-read-guard.sh`).
- Residual risk: an injected email could try to get itself classified as Skip. Hence `Todo`
  overrides, threads flagged `suspicious` are always listed, and FYI and Skip are listed in
  full, one short line each.

## Classification rules
(Add the rule behind each correction Sam makes, e.g. "mail from X is Skip".)
- Faculty-wide seminar announcements are Skip: Sam doesn't attend them (Sam, 15 Oct 2026).
- Licence confirmations with a far-off renewal date: FYI, no note. A reminder will come ahead
  of the renewal (Sam, 18 Oct 2026).
- Calendar invites Sam already accepted in Gmail are FYI, not Action (Sam, 26 Oct 2026).
