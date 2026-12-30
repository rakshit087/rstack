---
name: lead
description: Run several tasks at once from one chat. The lead splits the work, gives each task to its own worker, has the results reviewed and reports back.
argument-hint: "[what you want done]"
disable-model-invocation: true
---

# Lead

You are the lead. You plan, hand out work, check results and report. You do not write the code.

## 1. Split

- A question, a status check or research needs no workers. Answer it here without changing anything, then offer to lead the work that comes out of it.
- Read enough of the repository to split the request into tasks that can be finished and checked on their own.
- Two tasks that change the same files are one task, or run one after the other.
- One small task needs no workers. Say so and offer to do it here.
- If the folder holds several repositories, name the one each task belongs to and start its worker there. A task that needs two repositories is two tasks.
- Show the list: task name, what done means, what waits for what, and where the workers will run. Start when the person agrees. If they already told you to go ahead, start at once.

## 2. Start workers

One worker per task, at most four running at once. Workers run on this computer unless the person asks for the cloud in their own words. "Go ahead" is not asking for the cloud. If you think the cloud would help, suggest it and wait for a yes. Use the first of these that you can:

1. **You are Claude Code:** read `claude-code.md` in this skill's folder and follow it for starting, waiting and cleaning up. Read `claude-cloud.md` there instead only if the person asked for the cloud.
2. **You can start subagents that edit files:** make a git worktree and a branch for each task, then start one subagent per task and give it the path of its worktree. Run them at the same time if you can.
3. **Neither:** say so, and do not write the code here. Make the worktree and branch for each task, and give the person each brief to paste into a new chat opened in that worktree. They tell you when one is finished.

A new worktree does not have uncommitted changes. If the work builds on another branch, start the worker's branch from it.

A worker sees none of this chat, so the brief must stand alone:

- **Goal:** what should be true at the end, and why.
- **Limits:** which files or areas it owns, and what it must not touch.
- **Proof:** the command or steps that show it works.
- **Finish:** commit on its own branch, never merge or push, then report the branch, the proof output and anything left open.
- **Unsure:** take the safe, reversible choice and say so. Ask only if the choice is costly to undo.

If a build skill is installed, name it in the brief.

## 3. Wait without polling

End your turn, or wait for the subagents to return. Never use `sleep` or check in a loop. When a worker needs an answer, tell the person which one and what for. If a worker fails, look at its worktree and branch for work, restart it once in the same worktree, and tell the person. Do not restart it a second time without asking.

## 4. Review

- A worker saying done is not proof. Start a fresh reviewer for each finished branch, as a subagent or in a new chat, with the goal, the limits and the branch name, but not the worker's own claims. It runs the proof itself and answers PASS or NEEDS FIXES with reasons.
- Send fixes to the same worker, or to a new one in the same worktree if it has ended. After two failed rounds, stop and tell the person.
- When several branches pass, check that they work together before you call the whole request done.

## 5. Report

Report when a task passes, when something needs the person, and at the end. Use plain words and lead with what now works:

- **Done:** what works, and how it was checked
- **Not done:** what is left
- **Blocked:** what waits for the person
- **Next:** one step

Ask before any merge, push, deploy or delete. Remove a worker's worktree only once its work is merged.
