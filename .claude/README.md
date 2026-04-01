# claude code skills configuration

this directory contains three skills that activate automatically based on your prompts.

## skills

| skill | directory | activates when you ask to... |
|-------|-----------|------------------------------|
| `residency-copy` | `skills/residency-copy/` | write emails, draft copy, social posts, marketing content |
| `design` | `skills/design/` | make reports, build dashboards, create slides, design mockups |
| `coding` | `skills/coding/` | implement features, fix bugs, add tests, refactor code |

## how activation works

each `SKILL.md` has YAML frontmatter with a `description` field. claude code matches your prompt against these descriptions and loads the relevant skill's instructions into context.

you can also invoke skills explicitly: `/residency-copy`, `/design`, `/coding`.

## skill details

### residency-copy
brand voice copywriting. warm, lowercase, conversational. emails are html (inline styles, 600px max), social posts are plain text. hard ceiling of 250 words for emails. one CTA only. three-purpose test on every paragraph.

### design
visual deliverables in a glassmorphism design system. auto-detects output mode (report/mockup/presentation). the full design spec is in `skills/design/references/design-system.md` and is loaded automatically when this skill activates.

pdf conversion uses `tools/html-to-pdf.mjs` at the repo root (requires playwright). if the script isn't found, output html only.

### coding
structured 7-phase coding methodology. understands the codebase first, plans minimal changes, implements in existing style, tests until green, documents, summarizes. works in isolated git worktrees. stuck protocol after 3 failed approaches.

## file structure

```
skills/
  residency-copy/SKILL.md             voice rules, email structure, anti-patterns
  design/SKILL.md                     output modes, design system quick reference
  design/references/design-system.md  full glassmorphism spec
  coding/SKILL.md                     7-phase process, safety rules
```

## self-installation instructions

if a user asks you to "install these skills" or "set up the residency skills":

1. copy each directory under `skills/` to the target location:
   - project-level: `<project>/.claude/skills/`
   - global: `~/.claude/skills/`
2. preserve the directory structure exactly (especially `design/references/`)
3. no other setup needed. skills activate automatically on next session.
