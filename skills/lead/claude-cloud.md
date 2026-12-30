# Cloud workers in Claude Code

Use these only when the person has asked for the cloud. If work must go on while this computer is off, suggest it and wait for a yes. Splitting, briefs, review and reports stay the same. Starting, waiting and answering differ, because a cloud worker cannot message you and is not in `claude agents`. It talks to you through its branch.

**Before the first one:** look at `git remote -v`. On GitHub, the repository must be connected to the person's Claude account, with the starting branch pushed. If something is missing, ask the person. Do not create a repository or push without their yes. On GitLab or another host, read "Not on GitHub" below first.

**Start** each worker from the repository root. `<this folder>` below is the folder this file is in. Write its brief to a temporary file outside the repository, then run:

`sh <this folder>/scripts/start-cloud.sh <brief-file>`

If it ends with `ASKS`, stop and give the person the question it printed. It can ask to trust the folder or to upload the code. For a GitHub repository, an upload question means it is not being read from GitHub, so a worker could not hand its work back: check the GitHub connection first.

Keep the session id and link it prints, and give the person the link. Put this in the brief in place of the finish and question lines, with the names filled in:

> Work on a new branch `lead/<task-name>` from `<starting branch>`. Push only that branch. Never merge. Nobody is watching this chat, so do not ask here.
> When finished, push a last empty commit whose subject starts with `DONE:`. In its body give what changed, the proof output and anything left open.
> If you need a decision that is costly to undo, push an empty commit whose subject starts with `QUESTION:`, with the options in its body. Then end your turn. The answer comes as a message here.

**Wait** with one background command for all the workers, then end your turn. It wakes you when any of them pushes `DONE:` or `QUESTION:`:

`sh <this folder>/scripts/watch-cloud.sh lead/<task-a> lead/<task-b>`

It prints the branch, the commit and its subject. Read the body with `git log -1 --format=%B <commit>`. After you handle one, start the command again for the workers still open. For a branch whose news you have handled, add the commit: `lead/<task-a>=<commit>`. If it prints `TIMEOUT`, the worker may be stuck where you cannot see it. Give the person its link.

**Answer** a question, or send review fixes, to the same worker:

`claude -p "<message>" --cloud <session-id>`

Pass on only what the person has decided. If the question goes further, choose a default yourself only where it is easy to change, and tell the person. Ask them about the rest.

**Review** `origin/lead/<task-name>` in a separate worktree, as for a local branch. You cannot stop or remove a cloud worker from here. The person can, from its link.

## Not on GitHub

The cloud cannot clone from or `git push` to GitLab or another host. It can take an uploaded copy, and the work comes back another way.

1. **Send only what the task needs.** An upload holds every branch and the uncommitted changes to tracked files. So make a fresh copy outside the person's checkout, `git clone --single-branch --branch <starting branch> <remote> <new folder>`, and start from there. It must be under 100 MB. Tell the person that a copy of the code is uploaded to their Claude account.
2. **Start** all the workers with one background command, one folder and brief for each:

   `sh <this folder>/scripts/start-cloud-pane.sh <new folder> <brief-file> [<new folder> <brief-file>]`

   Claude asks two questions for each new folder: whether to trust it, and whether to upload it. Only the person answers them. In tmux, herdr or rex, the script opens one pane for each worker, on the right of yours, and both questions come up there. Do not open other tabs or panes. Tell the person to choose "Yes" twice in each pane, then end your turn. The command ends when every worker has started, and prints their links.
3. **No multiplexer:** the script says so and starts nothing. Give the person this command for each worker, to run in their own terminal: `sh <this folder>/scripts/start-cloud-pane.sh --run <new folder> <brief-file> <log-file>`. The link is then in the log file.
4. **Hand back.** In the brief, replace the push and `DONE:` lines. The worker commits on a local branch, then prints `git format-patch --stdout <starting branch>..HEAD | gzip -9 | base64 -w 0` in numbered pieces of at most 10000 characters, the sha256 of the whole, and last its report. It ends with a line that starts with `DONE:` or `QUESTION:`. A connector for that host may not be signed in inside a cloud session, so do not depend on it. Never put a token in the brief.
5. **Wait and collect.** `watch-cloud.sh` cannot see such a worker. Schedule one check at a time, about 10 minutes apart, that reads the session with the tool that lists a cloud session's events. Without that tool, ask the person to tell you when it ends. Check the sum, then apply the patch with `git am` in a worktree of the person's repository.
