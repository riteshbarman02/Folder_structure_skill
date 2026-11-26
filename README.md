# Folder structure skill

An agent skill that sets up and enforces one folder structure for frontend
projects, for Claude Code, Codex and Antigravity.

## Rules it applies

- Folder names are lowercase, with hyphens between words.
- All application code lives in `src/`.
- Folders go at most three levels below `src/` (and below `public/`).
- Every project has an up to date `folder-structure.md` at its root.

## Install

```bash
./install.sh                              # for every project on this machine
./install.sh --project /path/to/project   # for one project
```

| Agent       | All projects                | One project       |
|-------------|-----------------------------|-------------------|
| Claude Code | `~/.claude/skills/`         | `.claude/skills/` |
| Codex       | `~/.agents/skills/`         | `.agents/skills/` |
| Antigravity | `~/.gemini/config/skills/`  | `.agents/skills/` |

Run the same command again after changing the skill.

## Use

Ask the agent, for example:

- "Set up the folder structure for this new project."
- "Audit this project's folder structure."
- "Write folder-structure.md for this project."

The agent can also pick the skill up on its own when it adds or moves files.

## Check a project without an agent

```bash
node skills/folder-structure/scripts/check-structure.mjs /path/to/project
```

## Layout

```
skills/folder-structure/
├── SKILL.md    the rules and procedures the agent follows
├── assets/     template for a project's folder-structure.md
└── scripts/    check-structure.mjs
```
