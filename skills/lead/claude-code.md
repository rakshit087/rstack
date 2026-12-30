# Workers in Claude Code

The person watches the workers with `claude agents` in a second pane, tab or window of any terminal. They can open any worker there and talk to it.

## Start

One background session per task:

```
claude --bg --name <task-name> "<brief>"
```

Run it from the repository root and note the id it prints. Each worker moves to its own worktree, which normally starts from the remote's default branch. It does not see uncommitted changes or unpushed commits. If the work builds on another branch, commit there and tell the worker to create its branch from it.

If it answers `Workspace not trusted`, stop and ask the person to run `claude` once in that folder and accept the question.

Add these two lines to the brief:

- **Finish:** send the result to the lead with `SendMessage`: the branch, the proof output and anything left open. Give it your session name, which `/list-agents` or `claude agents --json` shows.
- **Unsure:** to ask, do not open a question dialog: send the question to the lead with `SendMessage`, then end the turn.

Worktrees are kept in `.claude/worktrees/`. If git shows that folder as untracked, leave it, and ask before adding it to `.gitignore`.

## Wait without polling

- Ask for a notice when each worker goes idle (`SendMessage` with `notify_when_idle`), then end your turn. The notice wakes you.
- A worker stuck in a question or permission dialog sends no notice. Each time you wake, check the state of every worker. When you start waiting, remind the person to look at `claude agents` for workers that need input.
- Never use `sleep` or check in a loop.
- `claude agents --json --all --cwd <repository>` shows every worker's state. Run it when a notice arrives, when the person asks, or when you have lost track. Read the `state` of the workers you started and ignore the person's other sessions. Trust it over your memory.

| State | What to do |
| - | - |
| `working` | Leave it alone |
| `blocked` | It needs an answer. Read `claude logs <id>` to see whether it is a question or a permission, then tell the person which worker and what for. You cannot approve a permission for it |
| `done` | Review it, even if its message has not arrived. Before `done`, do not review, even if a commit is there |
| `failed`, `stopped` | `claude logs` may not work here. Check the worker's worktree and branch for work, restart it once in the same worktree, and tell the person. Do not restart it a second time without asking |

## Review and clean up

- Run each reviewer as a subagent. Reviewers run inside this chat and do not show in `claude agents`.
- Send fixes to the same worker with `SendMessage`.
- After an approved merge, remove finished workers with `claude rm <id>`, but only once their work is merged.
