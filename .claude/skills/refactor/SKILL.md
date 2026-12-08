---
name: refactor
description: Reorganize the context/ folder so notes stay easy to find. Use when the user runs /refactor, asks to reorganize or clean up context, or when an index has grown past ~40 entries.
---

# Refactor context

You own the structure of `context/`. Your goal is to make it easy for the agent to find
what a task needs while reading as little as possible. You may create folders, split,
merge, rename and move notes, and rewrite indexes. You may not touch anything outside
`context/`, except `tasks.md` (scheduled tasks), to move items between it and the notes.

## 1. Survey

- List the whole `context/` tree with note sizes.
- Read every `INDEX.md`, every note in full, and `tasks.md`. Most operations below depend
  on what a fact says, not just where it sits.
- Go through the operations below and find where each one applies.

### Refactoring operations

This list is open, not complete. It grows as real use shows new kinds of disorder. If you
see a problem that none of these covers, or an operation that should be defined
differently, tell the user and propose the change to this list.

**Structure**
- **Fix indexes:** add notes missing from their folder's index; remove entries pointing to
  missing files; rewrite descriptions that no longer match the note.
- **Stable descriptions:** remove volatile details from index and frontmatter descriptions
  (counts, names, status words) that go stale without anyone noticing.
- **Split an index:** an index with more than ~40 entries gets subfolders.
- **Group:** related notes that should share a folder (for example, eight notes about
  people, or five about courses the user teaches).
- **Split a note:** a note that has grown too long or covers several subjects.
- **Merge:** duplicate notes, or notes about the same thing.
- **External references:** before moving or renaming a note, look for links to it from
  outside `context/` (`CLAUDE.md`, skills, agents, scripts). Update them, or leave the note
  where it is; `CLAUDE.md` changes need the user's approval.

**Scope: is each fact at the right level?**
- **Generalize:** a preference, policy or rule saved in a narrow note (a topic, a person, a
  task) that actually applies more widely. Move it up to the general note it belongs in
  (a tool, a domain, the profile), or propose it as a `CLAUDE.md` rule. Propose it only
  when the rule clearly shows up in more than one area; a rule that sounds general but came
  from one kind of work usually belongs to that work. Ask the user before moving it.
- **Specialize:** a rule in a general note that applies only to one person, place or
  topic. Move it down to that note and leave a link.
- **Rehome tool facts:** facts about a capability (how a connector, CLI or account behaves,
  its limits, workarounds) saved in a topic note or in `tasks.md`. Move them to that
  capability's note.
- **Missing capability notes:** a capability mentioned in passing that has no note of its
  own. Create one.

**Consistency**
- **Consolidate an entity:** facts about one person, machine, project or account scattered
  across several notes. Give the entity one home and have the other notes link to it.
- **Single source of truth:** the same fact stated in several notes, which can drift
  apart. Keep it in one place and link to it.
- **Pair rules with their exceptions:** a general rule and an exception to it saved in
  different notes. Put the exception next to the rule.
- **Resolve contradictions:** facts that disagree. Ask the user; don't guess. If one side
  can be checked directly (run the command, open the file), check it and report.
- **Rule strength:** a rule saved as "always" or "never" from a single correction. Ask
  whether it is really a fixed rule or a judgment call, and if it is a judgment call,
  rewrite it as a guideline with the reasoning behind it.

**Time**
- **Current state, not history:** a fact recorded as the story of how it changed. Keep only
  the current value (git keeps the history).
- **Expiring facts:** facts true only until a known date (an allocation, a deadline, a
  temporary arrangement). Mark them with that date, or drop them once it has passed.
- **Stale facts:** facts that are likely out of date (old `updated` dates, "in progress",
  past deadlines). Ask about them.
- **Tasks in notes:** "waiting for…", "next step", "once X confirms", "for now". They belong
  in `tasks.md`.
- **Facts in tasks:** lasting facts written in `tasks.md`. They belong in a note.
- **Close tasks:** tasks in `tasks.md` that look done, stuck or past due.

**Kind of knowledge**
- **Separate procedure, policy and record:** a note that mixes how to handle something
  (procedure), what the user decided (policy), and a log of past cases (records). Split
  them, or give each its own section. Recurring kinds of requests may deserve their own
  playbook notes.
- **Known unknowns:** placeholders such as "not shared yet" or "unknown". Keep one only if
  an open task depends on it, and then as a step in that task in `tasks.md`; drop the rest
  (ask when a task needs it). When asking about them, say where each one came from.
- **External home:** facts that belong in an outside system the user already relies on
  (trips and dates in the calendar, contacts in the address book) rather than in a note.
  Propose moving them there, or connecting that system if it isn't connected yet.

## 2. Propose

Show the user a short plan before changing anything:

- the moves, merges, splits and new folders, and the reasoning for each
- anything you want to delete, and why
- items to move between notes and `tasks.md`, and tasks to close
- **questions**: contradictions, possibly stale facts, whether a preference is general,
  and known unknowns. Ask about them in one batch. Don't guess.

Wait for the user's approval. Apply their corrections.

## 3. Apply

- Make the approved changes.
- Every folder you create gets an `INDEX.md` with one line per entry:
  `- [Title](path) — description`. Folder entries in a parent index point to the child's
  `INDEX.md` and describe what the folder holds.
- Keep the root `INDEX.md` short: mostly folders, with few loose notes.
- `context/profile.md` stays where it is.
- Update links between notes that point to moved files.
- Update the `updated` date on notes whose content changed.

## 4. Verify

- Every note is reachable from `context/INDEX.md` by following indexes.
- Every index entry points to a file that exists.
- No information was lost, except deletions the user approved.
- No open tasks remain in notes, and every link in `tasks.md` points to a file that exists.

## 5. Commit and report

- One commit for the whole refactor: `refactor: <one-line summary>`.
- Tell the user what changed, what was deleted, and what they answered.
- If you think a rule in `CLAUDE.md` should change based on what you saw, propose the
  change. Don't edit `CLAUDE.md` yourself.
- If you saw disorder that no operation in the list covers, or an operation that should
  be defined differently, propose the change to the list.
