# rstack

Nine small skills for [Claude Code](https://code.claude.com/docs) that take work from an idea to live software.

rstack focuses on two things:

- **Simplicity.** Each skill is one short Markdown file you can read in a few minutes. The skills push Claude the same way: a one-page brief, the smallest change that fully works, and proof in the running app.
- **Customizability.** There is no build step and nothing to configure. To change how a skill behaves, edit its text. To drop one, delete its folder.

See all nine build a real app in under two minutes:

https://github.com/user-attachments/assets/fe7b0f07-6afd-487f-b05c-fff430bb72b6

## The skills

| Skill | What it does | How it starts |
| - | - | - |
| `shape` | Turns an idea into a one-page brief. It asks questions in rounds, each with a recommended answer, and builds throwaway versions you can try. | By itself or by hand |
| `build` | Builds one agreed slice with the least code that fully solves it. | By itself or by hand |
| `review` | Reviews a change and answers PASS or NEEDS FIXES. It never edits. | By itself or by hand |
| `debug` | Finds and fixes the cause of a bug, starting from evidence. | By itself or by hand |
| `land` | Merges reviewed work, proves it on staging and cleans up. It never touches production. | By itself or by hand |
| `lead` | Splits a request between background workers, on your computer or in the cloud, has each result reviewed and reports back. | By hand |
| `architect` | Finds where a codebase's structure causes bugs and slow changes, and shows fixes as before and after pictures. | By hand |
| `make-prove` | Writes a `prove-<product>` skill for your repo, so Claude can start the app and use it like a person would. | By hand |
| `retro` | Turns repeated mistakes into automatic checks, and removes rules that no longer help. | By hand |

"By itself" means Claude can pick the skill when your request fits. To start any of them by hand, type its name after `/rstack:`.

## Install

You need [Claude Code](https://code.claude.com/docs). Pick one way, not both.

### As a plugin

Best if you want to use the skills as they are.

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

### As a folder you can edit

Best if you want to make the skills your own. Fork this repo first if you want to keep your changes on GitHub, and use your fork's address below.

```bash
git clone https://github.com/rakshit087/rstack.git ~/.claude/skills/rstack
```

Claude Code loads the folder when a session starts. To update later, run `git pull` in it.

### Check that it worked

```bash
claude plugin list
```

`rstack` should be in the list and enabled. If Claude Code was already open, start a new session.

## Use it

A typical feature:

```text
/rstack:shape I want customers to be able to pause their subscription
/rstack:build the first slice from the brief
/rstack:review
/rstack:land
```

For several tasks at once:

```text
/rstack:lead add CSV export, fix the date picker and speed up the search page
```

Run `/rstack:make-prove` once in each product's repo. `build`, `review`, `debug` and `land` use the skill it writes to check the running app.

## Make it yours

These steps are for the folder install. Start a new session after a change.

- **Change a rule.** Edit `skills/<name>/SKILL.md`. For example, `build` splits work past about 400 changed lines and `lead` runs at most four workers at once. Both are plain sentences you can change.
- **Remove a skill.** Delete its folder in `skills/`. Some skills name each other, such as `build` handing over to `review`, so search for the name and edit those lines too.
- **Add a skill.** Create `skills/<name>/SKILL.md` with a `name` and a `description` at the top. The [skills documentation](https://code.claude.com/docs/en/skills) covers the format.

## Good to know

- `lead` needs a Claude Code version with background sessions. Its cloud workers also need the `expect` command, a repo on GitHub and that repo connected to your Claude account.
- A few skills mention optional tools, such as CodeGraph or Playwright. They are used only if you have them.

## Uninstall

For the plugin:

```bash
claude plugin uninstall rstack@rstack
```

For the folder, delete `~/.claude/skills/rstack`. Save any edits you want to keep first.

## Credits and licence

rstack is [MIT licensed](LICENSE). It adapts ideas from [pstack](https://github.com/cursor/plugins/tree/main/pstack), [Matt Pocock's skills](https://github.com/mattpocock/skills) and [Superpowers](https://github.com/obra/superpowers). `architect` is adapted from two of Matt Pocock's skills. The details are in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
