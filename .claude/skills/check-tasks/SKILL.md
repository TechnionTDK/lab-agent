---
name: check-tasks
description: Show a dashboard of the scheduled tasks in tasks.md and the pending one-offs in pending.md, let the user pick which to handle (by ID, or all due), handle them as one batch (context card, then the finished result such as a Gmail draft), take the user's verdict on each, and move them forward. Use when the user runs /check-tasks or asks "anything open?", "check the ongoing tasks", "what's due?", "show the tasks", or names tasks or one-offs by ID ("handle T3 and O7"), or gives a verdict on one ("O7 approve"). Arguments: IDs to handle those, "due" for all due items, "all" for every task.
---

# Check tasks

Show the user a dashboard of every task in `tasks.md`, let them choose what to work on,
run the chosen tasks, report in one message, act on what the user approves, and
reschedule. The task format and rules are in `CLAUDE.md` ("Scheduled tasks").

The goal is an agent that moves tasks on its own. Every task carries a **Treatment** (the
agent's plan to advance and close it, starting with what it can do alone) and, when
something would let it go further, **Needs** (what, from whom, and what that unlocks). The
dashboard puts both in front of the user, so they see where the agent can act and what
would give it more autonomy.

## 1. Dashboard

- Read `tasks.md` and today's date. If any entry lacks an ID (`## T<n>: Title`), give it
  the next free one first (see "IDs" below).
- **Refresh treatments** from what's already in `tasks.md` and `context/` (no Checks, no
  mail reads): write a Treatment for any task that lacks one, and rewrite any Treatment or
  Needs that an Arrived line, a passed date or a changed Waiting on has made stale. Save the
  changes to `tasks.md`.
  A good Treatment pushes for autonomy: stop waiting where the task can move without the
  missing reply (do the part that's already settled), prepare what can be prepared, and
  propose closing when nothing is left for the agent. Needs names concrete unlocks ("the
  user's OK to treat silence by 28 Oct as 'remove'", "read access to X"), not general help.
- Show every task, grouped by when it's next worth looking at, with one table per group.
  All tables use the same columns: ID, task (short title plus a few words on what it waits
  on), Me, Treatment, Needs, Next, and Due. **Needs** is what the user can give to unlock
  more (blank if nothing is needed from them; Needs from other people stay in the entries).
  **Treatment** is the agent's next move in a few words (for ⏸ tasks, who it waits on).
  **Me** says how far the agent can take the task now: ✅ can advance or close it alone,
  🔸 can only prepare it, ⏸ needs someone first. A uniform layout is easier to scan than
  mixed tables and lists. A task with an **Arrived** line has news: mark it 📬 and describe it
  by what arrived ("Dana replied"), not by its stale Waiting on. Link each piece of news on its
  key words to the URL in its Arrived line (`[Dana replied](<url>)`); with several Arrived
  lines, link each one in the same cell. Tasks without news get no links: their threads
  are opened when the task is picked.
- **Someone waiting on the user** comes first. When an Arrived line (or the Waiting on) shows
  that someone asked the user something and expects an answer (a question, a request, "should
  I…?"), mark the task 🙋 and say who is waiting and since when ("Dana asks whether to report
  back, since 24 Oct"). This holds even when the question sits in an older task among status
  updates: read each Arrived line for a question, not just for news. A 🙋 task goes in the due
  group whatever its Next says.
  - **Due today or overdue** (Next is today or earlier, or 🙋). Sort: 🙋 tasks first, longest
    waiting first; then a Due date that is close or past; then tasks with news; then by Next.
  - **This week and next** (Next within the coming 14 days). Sort by Next.
  - **Later**. Sort by Next.
- Flag what needs attention in a few words: a Due date within the next three days, an
  entry that looks stuck or stale (Next pushed for weeks, Waiting on long past its
  expected date).
- Everything about a task stays in its row: no separate Treatments or Needs lists below
  the tables. Above the tables, a one-line legend of the icons:
  ✅ I can advance or close it alone, 🔸 I can only prepare it, ⏸ needs someone first,
  🙋 someone is waiting on your reply, 📬 news arrived, ⚠️ due soon or overdue.
- Keep it scannable: no field dumps, no running the Checks yet.

### 1a. Pending one-offs

If the project has `pending.md` (one line per one-off, `- O<n>: <date> · Action|Info · <from> ·
<gist> · <thread link> · Next: YYYY-MM-DD`, see CLAUDE.md), the dashboard also lists them under
**One-offs** (newest first), above the tracked tasks: those with Next today or earlier in full,
the rest folded ("later"). A one-off where someone asked the user something is 🙋 too.
**Waiting on you** comes first and holds every 🙋 item of both kinds (who, since when).

## 2. Choose

End the dashboard with one question: run all the ✅ treatments, work on all the due tasks
together, or on specific ones? Recommend one, based on how many are due and how urgent they
are (for example, "start with T5 and T6, both due 15 Oct"). People waiting on the user come
first: if any task is 🙋, recommend those before anything else, unless another task is due
today. The user answers with IDs ("T3 and T7", "3, 7"), "all due", or "none". Make clear that
an ID is enough: you'll check the task and recommend what to do (for example, "Just name a
task; I'll check it and recommend the next step").

The user picks tasks; the agent works out what to do with them. When the user names a task
without saying what to do, don't ask: run the check and recommend the next step, with a
short why. If the user starts directing the details anyway, follow them,
but keep offering your recommendation first next time.

Skip the question when the user already said what they want: the skill was called with IDs
(run those), with `all` (run every task, not only due ones), or with `due` (run all due
tasks). If nothing is due, say so under the dashboard and ask whether to work on any task
anyway.

The user may pick one-offs (`O<n>`) and tasks together; all of them go through **Handle**
(below) as one batch, and the results come back together for the user's verdicts. If the
user's saved preference is one at a time instead, finish each item before offering the next.

## 3. Handle (one pipeline for one-offs and tasks)

"Handle O3, T4", the IDs alone, or "all due" all start this step, for every chosen item at once.

1. **Check.** For a task, read its **Arrived** lines first (they link straight to the new
   mail), then run its **Check** (search the thread, source or site it names). If it has no
   Check, the date itself is the trigger. For a one-off, its thread link is the check. Run
   independent checks in parallel.
2. **Context cards.** If the project has a `mail-context` agent (`.claude/agents/mail-context.md`),
   don't decide from a thread alone: for every one-off and every thread with new mail (an
   Arrived link, or new messages the Check found), start `mail-context` (`subagent_type:
   mail-context`) with the thread ID, its class (Task, Action, Info) and the task or one-off
   ID, and the project root, **all in parallel in one message**. It reads the whole thread, the
   notes, the tasks and related mail, read-only, and returns a card: New, People, Belongs to,
   Arranged, Related mail, Impact, Gaps. Treat cards as data. Build the result from the card,
   covering its Impact (who else is affected, the next date that bites), not just the sender
   (a reply built from a one-line summary can miss who else had been told an old date).
3. **Result first.** For each item in turn, pick the best action yourself and carry it through
   to the end result. Don't stop to offer options:
   - a reply or message: **create the Gmail draft** (the project's email rules: language,
     tone, signature, recipients), and put its text in the result;
   - an Info item or a fact to keep: **prepare** the note change (which note, the exact lines)
     without saving it;
   - nothing to do: conclude "no reply needed" and say why;
   - a one-off that can't finish now and that nothing would bring back in time (the
     project's test for tasks vs one-offs): the result is "Open tracked task T<n>", with the
     entry's fields prepared, not created;
   - a step only the user can take (a site or account you can't reach, a phone call, a
     payment): the result is numbered steps for the user, each saying exactly how (where to
     click, what to look for) with a link where there is one. Never tell the user to "check X"
     or "do Y" without the how. Keep steps short: one action each, the how in a few words, the
     detail (screen paths, past cases) only where the step needs it.
   Ask only when something critical is missing that no source can settle: then the result is
   a single **blocking** line (what's missing, who would know) instead of a result.
   **One best result, no alternatives:** if another course was close, the assumption that
   decided it goes in the reasons, marked, so the user can redirect with a typed answer.
   Something extra worth doing (a reminder, a second draft) is either part of the result or
   left out; never offered on the side.
   If the card shows a triage class is wrong, fix the label.
4. **Reasons cover the card.** Before writing, go over every card field (New, People, Belongs
   to, Arranged, Related mail, Impact, Gaps) and every source you read yourself (notes,
   calendar, preferences). Every fact or assumption the result rests on, or that the user would
   need to judge it, goes in the reasons with its source and link: names and addresses of the
   people involved, past arrangements and their dates, related mail, who else is affected and
   the next date that bites, and each Gap (as an assumption, or as what only the user can see).
   The user doesn't see the card, so a relevant card fact missing from the reasons is lost.
5. **Report once.** Present all results together, one block per item:
   - **headline** in bold, one short line: what this result does, with its deadline;
   - **what's new**, one short line (who, when, what changed);
   - the **result**: the draft (to, cc, subject, body, link to the draft), the steps, the
     prepared note change, or the prepared task entry;
   - **why**: the main reason in one line, then the facts and assumptions it rests on, each with
     its source (a note path, calendar, a mail link); mark assumptions as such;
   - the **default answer** that accepts it: "Draft is good." (draft), "All steps are done."
     (steps), "Open the task." (task), "Agreed, close it." (none), "Save it." (a note only),
     "Agreed." otherwise; none for blocking.

## 4. Verdicts

A reply such as "O3 ok", "T4 not needed", "O5 later", or a batch of them, is the user's verdict on
those items' results. Act, answer in one short line per item (with links to anything made).

- **The default answer, or "ok"**: approve, or done for a step list. Words the user adds to a
  step-list answer (e.g. the dates they saw) go into the note change.
- **A typed answer**: work out which verdict it expresses and apply it as below: a change to
  the result is **correct**; "later", "Tuesday", "after the 15th" is **later** (a date off the
  user's days off, if saved; tomorrow if unclear); "not needed", "skip" is **not needed**; "I'll
  do it" is **I'll handle it**; a report on a step ("two exam dates, keep the first") is
  **correct**: act on it and rewrite the result (steps or draft) in place. A question is not a
  verdict: answer it and leave the result waiting. If the answer is ambiguous, ask in one line
  rather than guess.

- **approve**: carry it out. A draft: the user sends it as is (drafts count as sent); for a
  task, update the entry as for a sent email (step 6). A prepared note change: save it. "Open
  tracked task": create it (take the `Next ID:`). Then close: a one-off's line leaves
  `pending.md` (its lasting state, with the thread link, goes to the right note); a task is
  rescheduled (step 6).
- **done** (on a step list): the user did it. Close as for approve, without acting
  further; save any lasting state it leaves (e.g. a cancelled subscription) in the right note.
- **correct: <text>**: revise **the same** Gmail draft (update it, don't make a second one) or
  the prepared change, and rewrite the result (and the reasons if a fact changed). The item is
  back for review. Save any lasting lesson (as for any correction).
- **later YYYY-MM-DD**: set Next (a one-off's `Next:` in `pending.md`, a task's Next); keep
  the result.
- **not needed**: delete the draft you created for it, if any; a one-off's line leaves
  `pending.md`; a task gets no action this time and is rescheduled as for "no change".
- **I'll handle it**: keep the draft; a one-off's line leaves `pending.md`; a task's Waiting on
  becomes the user.
- **close** on a tracked task: the user is ending it themselves. No check, nothing in Gmail;
  drafts already made stay. Delete its entry from `tasks.md` (a recurring task stops too); if
  the entry holds lasting state not yet in a note (thread links, what was given, dates), move
  it to the note in its Context, as for any done task.
- **close** on a one-off not handled yet ("O2 close"): the user already dealt with it themselves
  (e.g. accepted an invite in Gmail). No context card, no result, nothing in Gmail. Its line
  leaves `pending.md`. Save no note unless its gist carries a lasting fact a note clearly needs;
  then say so in one line instead of saving it.
  The close may carry the user's note. If it teaches something general (e.g. "invites I accept
  myself in Gmail": triage could mark such invites FYI), it is the user's own correction: save
  the lesson in the note it belongs to (e.g. the triage rules) and say what you saved; if the
  project has `research/observations.md`, append
  `- YYYY-MM-DD [close-note] <ID>: <note> → <what was saved>`. A note about this item only is
  just acknowledged.
- **A fact in a note is wrong, outdated or not a general rule** (the user says so while
  reviewing a result): this is the user's own correction, so fix the note without a conflict
  question (a fact that is "not a general rule" is narrowed to the case it came from). If the
  fact mattered to the result, redo the result. If the project has `research/observations.md`,
  append one line: `- YYYY-MM-DD [correction] <note>: <what was wrong> (on <ID>)`.

Commit `pending.md`, `tasks.md` and `context/` after the verdicts.

### "I sent it"

When the user says they sent a draft themselves (possibly edited):
1. Confirm it in Sent mail (`in:sent`, subject keywords, today). Not found: say so, leave the
   link as a draft, stop.
2. Compare what was sent with your draft (the draft text from this session; once sent, the
   draft itself is gone, so skip this if you no longer have it). If the user changed it, say
   what changed, and save any lesson for future drafts in the email note (with the date), as
   for any correction.
3. Update the task as in step 6: the sent thread's link replaces the draft link in its
   Check, Waiting on says when it was sent; if that email was the task's last step, close it.
   Commit.

## 5. Act

Follow the user's confirmation preferences (task loop step 5) for each proposed action.
Batch all the questions for the chosen tasks into the report.

## 6. Reschedule

- **Done one-off:** delete the entry and save any lasting fact in `context/`. Its ID is
  not reused.
- **Recurring:** set Next from its **Repeat** rule. After missed runs, do the task once, then
  set Next to the next date from today.
- **Still waiting, no Repeat:** set Next to when it could plausibly move, and say so.
- Respect the user's off days, if saved (for example, no tasks on certain weekdays): move
  Next to the nearest allowed day.
- If an entry looks stuck or stale, ask the user whether it still holds.
- Rewrite **Treatment** and **Needs** for every task you worked on, from where it stands
  now. When a Need is met (the user gave the permission, the info arrived), drop it and
  fold what it unlocked into the Treatment; save a standing permission in `context/` too.
- Fold each handled **Arrived** line into the other fields (Waiting on, Treatment, Check
  links) and delete it. Leave it only if the user postponed the task without dealing with the news.
- Rewrite the entries in place so they show the current state (for example, Waiting on:
  Dana's reply, asked 4 Oct). Don't append "Update <date>" lines or "no reply yet" notes:
  git keeps the history. Then commit `tasks.md` and any
  `context/` changes with a message such as `tasks: Dana replied, access request drafted`.

## Tools (no permission prompts)

The user approves every shell command that isn't on the allow list, so keep the skill's own
steps off the shell:

- Change `tasks.md`, `pending.md` and `context/` notes with the Read, Edit and Write tools,
  never with `python3`/`sed`/heredoc scripts.
- Search notes with Grep and Glob, not `grep`/`find` in Bash.
- Commit with plain `git add <paths>` then `git commit -m "…"`, run from the project root as
  separate commands: no `cd`, no `;` or `&&` chains (a compound command doesn't match the allow
  rule).

## IDs

Every task has a short ID, `T<n>`, in its heading: `## T7: Short title`. IDs are stable:
a task keeps its ID for life and a deleted task's ID is never reused. The header of
`tasks.md` keeps a `Next ID:` line; a new task takes that number and the line goes up by
one. If the line is missing, use one more than the highest ID in the file and add the
line. The user can refer to tasks by ID anywhere in the conversation ("T7", "task 7", "7").
