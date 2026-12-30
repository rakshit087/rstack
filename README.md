# rstack

Nine small skills that take work from an idea to live software, for any coding agent that reads [Agent Skills](https://agentskills.io): Claude Code, Codex, Cursor, Gemini CLI, OpenCode, Pi and others.

rstack focuses on two things:

- **Simplicity.** Each skill is plain Markdown you can read in a few minutes. The skills push your agent the same way: a one-page brief, the smallest change that fully works, and proof in the running app.
- **Customizability.** There is no build step and nothing to configure. To change how a skill behaves, edit its text. To drop one, delete its folder.

See all nine build a real app in under two minutes:

https://github.com/user-attachments/assets/60d3a800-fe1c-4f9a-a730-577247273f96

## The skills

| Skill | What it does | How it starts |
| - | - | - |
| `shape` | Turns an idea into a one-page brief. It asks questions in rounds, each with a recommended answer, and builds throwaway versions you can try. | By itself or by hand |
| `build` | Builds one agreed slice with the least code that fully solves it. | By itself or by hand |
| `review` | Reviews a change and answers PASS or NEEDS FIXES. It never edits. | By itself or by hand |
| `debug` | Finds and fixes the cause of a bug, starting from evidence. | By itself or by hand |
| `land` | Merges reviewed work, proves it on staging and cleans up. It never touches production. | By itself or by hand |
| `lead` | Splits a request between several workers, has each result reviewed and reports back. | By hand |
| `architect` | Finds where a codebase's structure causes bugs and slow changes, and shows fixes as before and after pictures. | By hand |
| `make-prove` | Writes a `prove-<product>` skill for your repo, so your agent can start the app and use it like a person would. | By hand |
| `retro` | Turns repeated mistakes into automatic checks, and removes rules that no longer help. | By hand |

"By itself" means the agent can pick the skill when your request fits. A few agents ignore the "by hand" setting and may offer those skills too.

## Install

### Any agent

This uses the open source [skills installer](https://github.com/vercel-labs/skills), which needs Node.js 22.20 or newer. It asks which skills and which agents you want.

```bash
npx skills add rakshit087/rstack -g
```

Leave out `-g` to install into the current project only. To update later:

```bash
npx skills update -g
```

### Claude Code plugin

In Claude Code you can install rstack as a plugin instead. Pick one way, not both.

```bash
claude plugin marketplace add rakshit087/rstack
```

```bash
claude plugin install rstack@rstack
```

To update later:

```bash
claude plugin marketplace update rstack
```

```bash
claude plugin update rstack@rstack
```

### By hand

Copy the folders inside `skills/` to where your agent looks for skills. That is `~/.agents/skills/` for most agents and `~/.claude/skills/` for Claude Code. Start a new session afterwards.

## Use it

Start a skill with your agent's shortcut:

| Agent | Shortcut |
| - | - |
| Claude Code | `/shape`, or `/rstack:shape` for the plugin |
| Codex | `$shape` |
| Cursor | `/shape` |
| OpenCode | `@shape` |
| Pi | `/skill:shape` |
| Gemini CLI and others | Ask in plain words: "use the shape skill" |

A typical feature, written the Claude Code and Cursor way:

```text
/shape I want customers to be able to pause their subscription
/build the first slice from the brief
/review
/land
```

For several tasks at once:

```text
/lead add CSV export, fix the date picker and speed up the search page
```

Run `make-prove` once in each product's repo. `build`, `review`, `debug` and `land` use the skill it writes to check the running app.

## What differs between agents

Eight of the nine skills give every agent the same instructions. Where one asks for a second opinion from a subagent and your agent has none, it uses a new chat or does the step itself. `lead` depends on what your agent can do:

| Your agent | How `lead` runs the workers |
| - | - |
| Claude Code | Background sessions you can open and talk to, on your computer or in the cloud |
| Has subagents, such as Codex and Cursor | One subagent per task, each in its own git worktree |
| Has no subagents, such as Pi | It prepares a worktree and a brief for each task, and you start each one in a new chat |

What has been tried so far: rstack was made and used in Claude Code. Gemini CLI, OpenCode and Pi find all nine skills after the install above. Codex offers the five that can start by themselves, and the four by-hand ones have not been tried there. Full tasks have not been run in any of these four yet. Cursor has not been tried. If something does not work in your agent, please [open an issue](https://github.com/rakshit087/rstack/issues).

## Make it yours

Fork this repo, change the text and install from your fork with `npx skills add <you>/rstack -g`. You can also edit the installed files directly, but an update can overwrite those edits. Start a new session after a change.

- **Change a rule.** Edit `skills/<name>/SKILL.md`. For example, `build` splits work past about 400 changed lines and `lead` runs at most four workers at once. Both are plain sentences you can change.
- **Remove a skill.** Delete its folder in `skills/`. Some skills name each other, such as `build` handing over to `review`, so search for the name and edit those lines too.
- **Add a skill.** Create `skills/<name>/SKILL.md` with a `name` and a `description` at the top. The [Agent Skills specification](https://agentskills.io/specification) covers the format.

## Good to know

- In Claude Code, `lead` needs a version with background sessions. Its cloud workers also need the `expect` command, and a repo on GitHub connected to your Claude account. For another host, such as GitLab, it asks before it uploads a copy.
- A few skills mention optional tools, such as CodeGraph or Playwright. They are used only if you have them.

## What it runs and sends

rstack is instructions in Markdown, plus three short shell scripts. It has no hooks, no servers and no tracking, and it never asks for a password or key. Your agent does the work with its own tools, under the permissions you give it. These skills reach further than the files in front of you:

- **`lead`** starts other agent sessions, which use your plan or credits. In Claude Code it can also start cloud sessions, but only when you ask for them. Those send the task to your own Claude account, work on the repo on GitHub and push only their own `lead/...` branches. For a repo on another host, a copy of one branch is uploaded instead. The scripts in `skills/lead/scripts/` start a cloud session, open a pane for the questions only you can answer, and wait for its branch.
- **`land`** merges the work you name and deploys it to staging, then removes the branches it no longer needs. It is told never to change production and never to force-push.
- **`build`, `debug`, `review` and `make-prove`** run your project's own commands, such as its tests and its app.
- **`retro`** reads your recent chats and merged work for one project, and is told never to copy secrets or personal data out of them.

## Uninstall

```bash
npx skills remove rakshit087/rstack -g
```

For the Claude Code plugin:

```bash
claude plugin uninstall rstack@rstack
```

## Credits and licence

rstack is [MIT licensed](LICENSE). It adapts ideas from [pstack](https://github.com/cursor/plugins/tree/main/pstack), [Matt Pocock's skills](https://github.com/mattpocock/skills) and [Superpowers](https://github.com/obra/superpowers). `architect` is adapted from two of Matt Pocock's skills. The details are in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
