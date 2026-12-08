# Example environment (fictional)

**Everything in this folder is invented.** The user, people, addresses, machines, tasks and
dates are fictional and do not describe the real deployment. The real memory is not published
(see the main README, "What is not included").

The files show what the agent's memory looks like after some weeks of use: the shape of the
notes, the indexes, the task entries and the pending one-offs, written in the formats that
`CLAUDE.md` and the skills define.

| File | Shows |
|---|---|
| `context/INDEX.md`, `context/tools/INDEX.md` | Hierarchical indexes, one line per note or folder |
| `context/profile.md` | The one fixed note, loaded in every session |
| `context/people.md` | People as a single home, with roles and the source of each fact |
| `context/tools/email.md` | A capability note: setup, allowed / ask / blocked tools, policies the user decided, drafting rules |
| `context/tools/mail-triage.md` | Triage setup: label IDs, security, and classification rules learned from corrections |
| `context/tools/ssh.md` | A capability note with a standing policy (read-only) |
| `tasks.md` | Scheduled tasks: the recurring triage task and a task waiting on a reply |
| `pending.md` | Pending one-offs added by triage |

To try the agent with this starting point instead of an empty one, copy the files over the
empty templates in the project root (`cp -R examples/context examples/tasks.md
examples/pending.md .`).
