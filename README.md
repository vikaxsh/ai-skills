# ai-skills

Personal collection of AI agent skills for [Claude Code](https://claude.com/claude-code).

Each skill is a folder under `skills/` with a `SKILL.md` (YAML frontmatter `name` + `description`, then instructions). The repo is also a Claude Code plugin marketplace.

## Skills

| Skill | What it does |
|---|---|
| [safe-commit](skills/safe-commit/SKILL.md) | Commit and push only after explicit approval, showing files, message and target first |

## Install

**Option A: plugin marketplace** (skills appear as `ai-skills:<name>`, update with `/plugin marketplace update`)

```
/plugin marketplace add vikaxsh/ai-skills
/plugin install ai-skills@vikaxsh
```

**Option B: symlink into `~/.claude/skills`** (skills appear as `<name>`, edits apply live)

```bash
git clone https://github.com/vikaxsh/ai-skills.git
cd ai-skills
./install.sh
```

Use one option, not both, or each skill loads twice.

## Add a skill

```
skills/
└── my-skill/
    ├── SKILL.md        # required
    ├── scripts/        # optional helpers the skill runs
    └── references/     # optional docs loaded on demand
```

`SKILL.md`:

```markdown
---
name: my-skill
description: What it does and when to use it. Claude reads this to decide when to load the skill, so name the triggers.
---

# My Skill

Instructions...
```

Then add a row to the table above. With Option B, re-run `./install.sh`.

## License

[MIT](LICENSE)
