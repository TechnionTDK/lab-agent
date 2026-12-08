# Tasks

What is still in progress or scheduled: waiting on a reply, a person, a date or a decision,
or due to run later or repeatedly. Knowledge goes in `context/`. Delete a one-off entry when
the task is done.

(Fictional example.)

Next ID: 4

## T1: Daily mail triage
- Covered through: 2026-10-27 08:40
- Treatment: run `/triage` when Sam asks; Sam runs it at the start of the day
- Next: 2026-10-28
- Repeat: daily, Sunday to Thursday
- Context: [mail-triage](context/tools/mail-triage.md)
- Opened: 2026-10-14

## T3: lab-gpu2: remove inactive accounts
- Arrived: 27 Oct, Alex replied they still need their account until the end of November https://mail.google.com/mail/u/0/#all/example-thread-1
- Waiting on: IT desk, on removing the two accounts Alex doesn't use (asked 20 Oct)
- Check: Alex: https://mail.google.com/mail/u/0/#all/example-thread-1
  IT desk: https://mail.google.com/mail/u/0/#all/example-thread-2
- Treatment: keep Alex's account; draft a nudge to the IT desk for the other two in the same
  thread; verify the removals on lab-gpu2 over SSH (read-only); close when both are gone
- Needs: Sam's OK to treat a student's silence after a dated notice as "remove", so future
  cleanups don't wait on every reply
- Next: 2026-10-28
- Repeat: every 3 days until IT has answered
- Context: [people](context/people.md), [ssh](context/tools/ssh.md)
- Opened: 2026-10-12
