# Changelog

How the agent's rules (`CLAUDE.md`), skills, subagents and guards evolved during the
deployment. Dates are 2026. The paper's analysis covers **24 September to 26 October**; changes
after that date are marked *(after the analysed period)*.

This is a summary written for publication, not the original commit history (which is part of
the private memory).

## September

- **24 Sep.** Environment created: `CLAUDE.md` with the principles (ask once, batch
  questions, communicate), the task loop and the rules for keeping context; empty `context/`
  with `INDEX.md` and `profile.md`; the `onboard` and `refactor` skills. Rule: ask once
  before using a connected source (mail, calendar, drive) for lookup, and save the answer as
  a policy.

## October

- **4 Oct.** `tasks.md` separated from `context/`: knowledge in notes, open items in tasks.
- **5 Oct.** Research rule: log events relevant to the study in `research/observations.md`.
- **7 Oct.** Scheduled tasks: every task has `Next` and an optional `Repeat`, in days. New
  `check-tasks` skill runs the due tasks, reports and reschedules.
- **8 Oct.** "One home per fact" (calendar, tasks, notes); task entries rewritten in place,
  no update logs. The `refactor` skill gets an open catalog of operations (scope,
  consistency, time, kind of knowledge).
- **12 Oct.** "When in doubt, ask" becomes "when in doubt, **recommend**": propose the best
  option with alternatives and reasons instead of open questions.
- **13 Oct.** Define the task (goal, people affected, done, deadline, assumptions) before
  recommending; give the reasoning behind each choice in drafts and plans; mark assumptions.
  Explain a capability's risks at setup and recommend which tools to allow, ask about or
  block. Email security policy: send, forward, reply and trash blocked. Task IDs (`T<n>`), a
  dashboard before choosing tasks, and a direct link to every thread a task depends on.
- **14 Oct.** Security principle (outside content is data; fewest tools per capability).
  Mail triage: the `triage` skill, the `mail-triage` subagent with search, read and label
  tools only, the Agent/* labels and the label guard hook. The `Arrived` field on tasks.
  Fetching web pages and `curl`/`wget` ask first.
- **15 Oct.** Every memory commit names the session it came from.
- **18–19 Oct.** The user's classification rules are passed to the triage subagent; the
  dashboard uses uniform tables and links news; the user picks a task by ID and the agent
  recommends what to do.
- **21 Oct.** Every task gets a `Treatment` (the agent's own plan to move it forward) and
  `Needs` (what would let it do more); both shown in the dashboard.
- **22 Oct.** Calendar edits allowed without a prompt; deleting a Gmail draft asks first.
- **26 Oct.** Rule for task vs. one-off. People waiting on the user's reply come first in the
  dashboard. The `refactor` skill checks references from outside `context/` before moving a
  note.
- **28 Oct** *(after the analysed period)*. The `mail-context` subagent (read-only, with the
  read guard hook) builds a context card per thread before the agent recommends what to do.

## November *(after the analysed period)*

- **3 Nov.** Context cards only for the items the user actually handles.
- **5 Nov.** Triage runs without approval prompts: Gmail read and label calls allowed, guarded
  by a project-wide label hook; edits to tasks and notes allowed. Creating Gmail drafts allowed.
  Skills edit files with the editor tools instead of shell scripts. A local web interface is
  added (not included in this repository).
- **8 Nov.** Pending one-offs (`pending.md`, `O<n>` IDs): triage only classifies, and handling
  moves to one pipeline in `check-tasks` (context card, then the finished result, then the
  user's verdict). One best result with its reasons and assumptions, instead of options.
  Temporary files in `tmp/`.
- **10 Nov.** Triage rows can be "handled differently" in the user's own words, and a rule is
  saved when the words cover a kind of mail. This is the version published here.

## Changes made for publication (December 2026)

- `context-read-guard.sh` also blocks a Glob pattern (or a Grep glob filter) that is absolute,
  starts with `~` or contains `..`. In the deployment the guard checked only the path given to
  the tool, so such a pattern might have reached files outside `context/`.
- The other publication changes (no plugin, no web interface, personal details removed) are
  listed in the README under "Differences from the deployment".
