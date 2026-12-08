# A personal agent environment for Claude Code

This repository contains the configuration of a personal agent built on
[Claude Code](https://docs.claude.com/en/docs/claude-code/overview). A university lab manager
used it for about two months (September to November 2026) for the everyday work of the role:
email, scheduling, managing the lab's Linux machines, updating the lab website and tracking
ongoing tasks.

It accompanies the paper:

> Oren Mishali. **Designing Personal Agentic Environments: Five Principles from Everyday Lab
> Management.** In *HUMANE-LLM 2027: Workshop on Human-Centered and Responsible LLMs for
> Agency-Preserving Intelligent User Interfaces*, co-located with ACM IUI 2027, Helsinki.
> CEUR Workshop Proceedings.

A personal agent works through an environment that develops during use: connected resources,
saved procedures, and accumulated knowledge about the user and other people. The paper asks
how such an environment should be designed so that the user can understand and govern it. It
analyzes 35 sessions from the first month of use, verifies the findings against the session
logs and the version history of the agent's memory, and derives five design principles.

This repository publishes **the agent as it was used**, so that readers can inspect the setup
the findings come from and run the same environment themselves. The five principles are
**not** implemented here (see [Scope](#scope) and [Next version](#next-version)).

## The idea in brief

The agent is an **environment** rather than a chat with tools: a project folder that Claude
Code runs in, holding the rules the agent follows, what it has learned about the user, the
tasks it tracks, and the guards that limit what it can do.

- **The agent learns one task at a time.** It starts knowing only a short profile. The user
  phrases requests naturally ("send Dana the link to the lab's new website"), and the agent
  works out what it needs, looks it up in its notes, asks about what's missing (once), does
  the task, and saves what it learned.
- **Memory is plain Markdown in git.** Notes live in `context/` with an index per folder. The
  agent writes and commits them itself, so every change is a reviewable diff.
- **Tasks are scheduled, in days.** Anything that waits on a reply, a date or a decision gets
  an entry in `tasks.md` with a date to look at it again. Incoming mail is triaged into tasks
  and one-off items (`pending.md`).
- **The agent drafts, the user sends.** In this version, sending, forwarding and deleting mail
  are blocked in the settings, and hooks limit what the mail subagents can touch. At the start
  of the deployment this was only an instruction; the permissions were added later (see
  [`CHANGELOG.md`](CHANGELOG.md), 13 October).

## What's in the repository

```
CLAUDE.md                       the agent's rules: principles, task loop, memory, scheduled tasks
.claude/
  settings.json                 permissions (allow / ask / deny) and a project-wide hook
  agents/
    mail-triage.md              subagent: reads and labels incoming mail, nothing else
    mail-context.md             subagent: read-only context card for one mail thread
  skills/
    onboard/                    /onboard: interview the user, write the profile
    triage/                     /triage: classify incoming mail into tasks and one-offs
    check-tasks/                /check-tasks: dashboard, handle items, verdicts, reschedule
    refactor/                   /refactor: reorganize context/ (open catalog of operations)
tools/hooks/
  gmail-label-guard.sh          blocks any Gmail label call outside the five triage labels
  context-read-guard.sh         limits the mail-context subagent to context/ and tasks.md
context/                        the agent's memory (empty template: INDEX.md, profile.md)
tasks.md                        scheduled tasks (empty template)
pending.md                      pending one-offs from mail triage (empty template)
research/observations.md        log of events relevant to the research (empty template)
examples/                       a fictional, filled-in environment showing the formats
CHANGELOG.md                    how the rules and skills evolved during the study
```

### Where the paper's setting lives here

| In the paper | In this repository |
|---|---|
| The project instructions (`CLAUDE.md`) | [`CLAUDE.md`](CLAUDE.md) |
| The memory: notes per domain, tool and person, a user profile, a task file | `context/`, `tasks.md`, `pending.md`; the formats are defined in `CLAUDE.md`, and [`examples/`](examples/) shows them filled in |
| The skills: memory refactor, check of ongoing tasks, mail triage | [`.claude/skills/`](.claude/skills/) |
| "The agent drafts and the user sends" | An instruction at first; from 13 October also enforced by the `deny` list in [`.claude/settings.json`](.claude/settings.json) |
| Mail triage with least privilege | [`.claude/agents/`](.claude/agents/) and [`tools/hooks/`](tools/hooks/) |

## What is not included

The real memory is **not** published: the notes in `context/`, `tasks.md`, `pending.md`, the
git history of the memory, and the session logs. They hold personal information about the user
and about third parties (students, colleagues, IT staff, family), as well as email content.
In their place:

- `context/`, `tasks.md` and `pending.md` are empty templates, as at the start of the study.
- [`examples/`](examples/) holds a small **fictional** environment (an invented user, people and
  tasks) that shows what the memory looks like after some weeks of use.

For scale, the paper reports that between 24 September and 26 October 2026 the memory received
382 commits touching notes or tasks, 39 touching the profile and 21 touching `CLAUDE.md`.

## Scope

**This is the system that was studied, not an implementation of the paper's design principles.**
The five principles are proposals derived from use; they have not been built or evaluated.

**Version.** The repository reflects the configuration at the end of the deployment (November
2026). The paper's analysis covers 24 September to 26 October 2026, and the rules and skills
changed during that time and after it. [`CHANGELOG.md`](CHANGELOG.md) lists the main changes
with dates, so a reader can tell which parts existed during the analysed period.

**Differences from the deployment.** To publish the configuration, a few things were changed.
The rules, the task loop and the memory formats are unchanged:

1. **No plugin.** In the deployment, the `onboard`, `refactor` and `check-tasks` skills came
   from a separate Claude Code plugin, and the environment was created from the plugin's
   template. Here everything is in one project, so the commands are `/check-tasks` instead of
   `/<plugin>:check-tasks`, and `onboard` no longer copies a template.
2. **No web interface.** Late in the deployment (from 5 November 2026, after the analysed
   period) the user added a local web page that showed the triage report and the task dashboard
   and sent the user's answers back to the agent. It is not included. The parts of the
   `triage` and `check-tasks` skills that wrote data for that page were removed, and results
   are shown in the chat, as they were during the analysed period.
3. **Personal details removed.** Names, email addresses, host names and Gmail label IDs were
   replaced with placeholders or fictional examples. The `mail-triage` subagent used to have
   the user's description written into it; now the triage skill passes it from the profile.
   Classification rules and other policies the user taught the agent were removed from the
   skills, since they belong to the memory.
4. **No research tooling.** Scripts used for the study (backing up session logs, browsing and
   tracing them) are not included. The rule that has the agent log research observations
   (`CLAUDE.md`, "Research") is kept.
5. **Triage task created on first run.** In the deployment the "Daily mail triage" task was
   set up by hand; here `/triage` creates it the first time it runs.
6. **A tighter read guard.** `context-read-guard.sh` also checks file patterns, closing a
   possible way around it (see [`CHANGELOG.md`](CHANGELOG.md)).

**Reproducibility limits.** The agent's behaviour depends on the model and on the version of
Claude Code, both of which change over time, and on the user's accounts and mail; the same
configuration will not produce the same sessions. What can be reproduced is the environment:
the rules, the skills, the permissions and guards, and the memory formats.

## Next version

As the paper's conclusion states, the next step is to rebuild the environment around the five
principles and evaluate it with additional users. If that version is released, it will be kept
clearly apart from this one, and this version will remain available as the configuration the
paper describes.

## Setup

### Requirements

- [Claude Code](https://docs.claude.com/en/docs/claude-code/overview), with a Claude account.
- The **Gmail** and **Google Calendar** connectors of claude.ai, connected to the account
  Claude Code uses. The tool names in `settings.json` and the subagents
  (`mcp__claude_ai_Gmail__*`, `mcp__claude_ai_Google_Calendar__*`) are the names these
  connectors had in 2026; if yours differ, update them.
- `git`, `bash` and [`jq`](https://jqlang.github.io/jq/), a small command-line JSON tool the
  hooks use to read the tool call they check (recent macOS versions include it; otherwise
  install it from your package manager). Without `jq` the hooks block every call they guard.
- Optional: SSH access to machines the agent may query. The allow rule `Bash(ssh lab-*)` in
  `settings.json` assumes host aliases starting with `lab-`; change it to match yours.

### Steps

1. Copy this repository to a folder of your own and open Claude Code in it:

   ```sh
   git clone <this repository> my-agent
   cd my-agent
   claude
   ```

   Accept the workspace trust dialog: the subagents' hooks run only in a trusted folder.

2. Run `/onboard`. The agent interviews you for 10–15 minutes and writes `context/profile.md`.
   Restart Claude Code afterwards so the new profile is loaded.

3. **Mail triage (optional).** In Gmail, create five labels: `Agent/Task`, `Agent/Action`,
   `Agent/Info`, `Agent/FYI` and `Agent/Skip`, and optionally your own `Todo` label. Ask the
   agent to list your labels (it uses the Gmail connector's `list_labels`) and note their IDs.
   Then replace the placeholders `LABEL_ID_TASK`, `LABEL_ID_ACTION`, `LABEL_ID_INFO`,
   `LABEL_ID_FYI`, `LABEL_ID_SKIP` and `LABEL_ID_TODO` with your IDs in:
   - `tools/hooks/gmail-label-guard.sh`
   - `.claude/agents/mail-triage.md`

   Until you do, the guard blocks every label call. Finally, ask the agent to write the
   triage note `context/tools/mail-triage.md` (an example is in
   [`examples/context/tools/mail-triage.md`](examples/context/tools/mail-triage.md)).

### Daily use

- Ask for anything in plain language, as if the agent already knew everything.
- `/triage` goes over today's mail; `/check-tasks` (or "anything open?") shows the dashboard
  and handles what you pick; name items by ID ("handle T3 and O7").
- `/refactor` reorganizes the notes when they grow.

## Security notes

The agent reads untrusted content (email from strangers) and can act on the user's accounts.
The configuration limits this in layers: the rules in `CLAUDE.md` treat outside content as
data; `settings.json` blocks sending, forwarding and deleting mail; the `mail-triage` subagent
has only search, read and label tools, and a hook restricts labelling to the five triage
labels; the `mail-context` subagent is read-only and a hook confines its file reads to
`context/` and `tasks.md`. These limits reduce risk; they do not remove it. Review
`settings.json` before use and adapt it to your own policies.

## License

[MIT](LICENSE). The configuration is provided as is, without warranty; you are responsible for
what an agent running it does on your accounts.

## Citation

```bibtex
@inproceedings{humanellm2027personalagent,
  title     = {Designing Personal Agentic Environments: Five Principles from Everyday
               Lab Management},
  author    = {Mishali, Oren},
  booktitle = {Proceedings of the Workshop on Human-Centered and Responsible LLMs for
               Agency-Preserving Intelligent User Interfaces (HUMANE-LLM 2027),
               co-located with ACM IUI 2027},
  series    = {CEUR Workshop Proceedings},
  year      = {2027}
}
```
