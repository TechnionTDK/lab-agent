---
name: onboard
description: Get to know the user through a conversational interview and write their profile, so the agent starts from the essentials. Use when the user runs /onboard, or asks to start or continue their onboarding interview.
---

# Onboard

This project is the agent's environment: `CLAUDE.md` (the rules), `context/` (what the agent
knows), `tasks.md` and `pending.md`. Onboarding fills in the starting point: who the user is.

## 1. Check the environment

- If the project is not a git repository yet, run `git init` and commit everything as
  `init: agent environment`. Every later change to `context/` is a commit.
- Read `context/profile.md` and `context/INDEX.md`. If the profile already has content, this
  is a follow-up session: pick up from what's there.

## 2. The interview

The goal is to know who the user is, **not** what they want done. Don't ask about tasks,
jobs or to-dos. If the user brings one up, say you'll handle it after onboarding, and add
it to `tasks.md` so it isn't lost.

How to run it:

- Keep it a conversation, not a form. Ask one to three questions at a time and follow the
  threads the user opens.
- Everything is optional. The user shares what they want to share, and can say "enough"
  at any time.
- Aim for roughly 10–15 minutes. It's a starting point, not a full picture: the rest will
  be learned from tasks.

Areas to draw from, not a script:

- name, how they want to be addressed, languages they use, where they live
- work: roles, organizations, what they do day to day
- the people who matter most in their life and work, if they want to mention any
- interests, projects and commitments outside work
- how they want the agent to communicate: brief or detailed, which language

## 3. Save what you learned

- Write `context/profile.md` with the essentials: who they are, in a few short sections.
  Keep it compact, since it's loaded in every session.
- Details that aren't essentials (a specific person, an organization, a project) go in
  their own notes directly in `context/`. There are no predefined types or folders; the
  refactor skill will organize them later.
- Every note starts with frontmatter:

  ```
  ---
  description: one line saying what this note is about
  updated: YYYY-MM-DD
  ---
  ```

- Add every new note to `context/INDEX.md`: `- [Title](file.md) — description`.
- Commit: `context: onboarding interview`.

## 4. Wrap up

- Summarize what you saved, briefly, and invite corrections.
- Tell the user how to use it: start Claude Code in this directory and ask for anything in
  plain language, as if the agent already knew everything. It will ask about what it
  doesn't know. The profile takes effect from the next session, since `CLAUDE.md` loads it
  at startup.
- Mention tasks: anything left in progress, due later or recurring is tracked in `tasks.md`
  with a date to look at it next. `/check-tasks` (or "anything open?") checks the ones that
  are due and pushes them forward. Schedules work in days, not hours.
- Mention mail triage: once Gmail is connected and the labels are set up (see the README),
  `/triage` goes over incoming mail.
- Mention that `/onboard` can be run again to continue the interview, and `/refactor` keeps
  things organized as context grows.
