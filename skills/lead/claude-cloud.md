# Cloud workers in Claude Code

Use these only when the person has asked for the cloud. If work must go on while this computer is off, suggest it and wait for a yes. Splitting, briefs, review and reports stay the same. Starting, waiting and answering differ, because a cloud worker cannot message you and is not in `claude agents`. It talks to you through its branch.

**Before the first one:** the repository must be on GitHub and connected to the person's Claude account, with the starting branch pushed. If something is missing, ask the person. Do not create a repository or push without their yes.

**Start** each worker from the repository root. `<this folder>` below is the folder this file is in. Write its brief to a temporary file outside the repository, then run:

`sh <this folder>/scripts/start-cloud.sh <brief-file>`

If it ends with `ASKS`, stop and give the person the question it printed. It can ask to trust the folder or to upload the code. An upload question means the repository is not being read from GitHub, so a worker could not hand its work back: check the GitHub connection first.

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
