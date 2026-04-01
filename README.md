# residency prompts

three claude code skills that encode the residency's approach to copywriting, design, and software engineering. each skill injects specific methodology, voice rules, and quality standards into claude's context so the output is consistent and opinionated.

these are prompt-only skills. no servers, no dependencies, no maintenance. just markdown files that tell claude how to work.

---

## what's in here

| skill | what it does | activates on |
|-------|-------------|-------------|
| **residency-copy** | writes emails, social posts, and marketing copy in a specific brand voice (warm, lowercase, conversational, never corporate) | "write an email", "draft copy", "social post" |
| **design** | creates html mockups, pdf reports, and slide decks following a glassmorphism design system (glass tiers, STIX Two Text + Manrope, specific color palette) | "make a report", "create a dashboard", "build slides" |
| **coding** | implements features and fixes bugs using a 7-phase process with git worktree isolation, mandatory testing, and a stuck protocol | "implement this", "fix this bug", "add tests" |

---

## installation

### quick start

```bash
git clone https://github.com/daniel-residency/residency-prompts.git
cd residency-prompts
./install.sh /path/to/your/project
```

this copies the three skills into your project's `.claude/skills/` directory. claude code picks them up automatically next time you start a session in that project.

### install globally (all projects)

```bash
./install.sh --global
```

copies skills to `~/.claude/skills/` so they're available in every claude code session, regardless of which project you're in.

### manual installation

if you'd rather do it yourself:

```bash
# into a specific project
mkdir -p /path/to/your/project/.claude/skills
cp -r .claude/skills/* /path/to/your/project/.claude/skills/

# or globally
cp -r .claude/skills/* ~/.claude/skills/
```

### for claude: self-installation

if someone tells you "install the residency skills" or "set yourself up with these skills," here's what to do:

1. copy each skill directory from `.claude/skills/` in this repo to the target project's `.claude/skills/` directory (or `~/.claude/skills/` for global install)
2. the directory structure must be preserved exactly:
   ```
   .claude/skills/
     residency-copy/SKILL.md
     design/SKILL.md
     design/references/design-system.md
     coding/SKILL.md
   ```
3. no other setup is needed. skills activate automatically based on the `description` field in each SKILL.md's YAML frontmatter.

---

## what each skill does

### residency-copy

writes all communications in a specific brand voice: warm, conversational, lowercase casual. like a sharp friend genuinely excited to loop someone in, never like a marketer.

**hard rules:**
- 250 word ceiling for emails (most are 100-150)
- one CTA only, ever
- no em dashes, no corporate speak, no superlatives
- specificity over adjectives ("12 founders across nyc, sf, and london" not "a global community")
- every paragraph must pass the three-purpose test: does it serve clarity, warmth, or persuasion?

**output:** html emails (inline styles, 600px max-width) or plain text for social posts.

**process:** read brief, declare 3 purposes, write, audit every paragraph against purposes, verify checklist, write final file.

---

### design

creates visual deliverables in a glassmorphism design language. auto-detects which mode to use:

| mode | trigger words | output |
|------|--------------|--------|
| report | report, analysis, summary, one-pager | html + pdf |
| mockup | mockup, dashboard, UI, page layout | self-contained html |
| presentation | slides, deck, talk | html with keyboard nav |

**design system highlights:**
- fonts: STIX Two Text (headlines) + Manrope (body), loaded via google fonts
- colors: ink #1A1A2E, accent blue #7B8FD4, soft violet #C5C0E8, mid gray #8E8EA0, frost #F0F1F8
- 4-tier glass system: glass-strong > glass-tint > glass > glass-receded
- css grid layout, 14-18px gaps, all lowercase text

the full design system specification (type scale, spacing tokens, glass CSS, component specs) lives in `.claude/skills/design/references/design-system.md` and claude reads it automatically when the skill activates.

**pdf conversion** (optional): reports can be converted to pdf using the included playwright script at `tools/html-to-pdf.mjs`. requires node.js and playwright. see [pdf setup](#pdf-setup-optional) below.

---

### coding

a structured methodology for implementing features, fixing bugs, and improving codebases. works in isolated git worktrees so the main branch is never touched.

**7-phase process:**
1. understand the codebase (read project files, tests, docs)
2. plan the implementation (minimal changes, consider edge cases)
3. implement (follow existing style, commit frequently)
4. commit and test (run real test suite, fix failures, repeat until green)
5. final commit (verify clean tree, review history)
6. document (create/update docs if needed)
7. summarize (structured summary of all changes)

**core philosophy:** commit boldly, test against prod, fix forward. half the code is half the bugs.

**safety rails:** never push to remote unless asked. never destructive-git on main. never commit secrets. stuck protocol: after 3 failed approaches, commit and document the problem.

---

## pdf setup (optional)

the design skill can convert html reports to pdf using playwright. this is optional -- the skill works fine producing html-only output.

to enable pdf conversion:

```bash
cd tools
npm install
npx playwright install chromium
```

then in any claude code session, the design skill will use `tools/html-to-pdf.mjs` for the conversion step.

---

## file structure

```
residency-prompts/
  .claude/
    skills/
      residency-copy/
        SKILL.md                    # brand voice, email structure, writing rules
      design/
        SKILL.md                    # output modes, design system quick reference
        references/
          design-system.md          # full glassmorphism spec (colors, glass, type, components)
      coding/
        SKILL.md                    # 7-phase process, safety rules, stuck protocol
  tools/
    html-to-pdf.mjs                # playwright-based html-to-pdf conversion
    package.json                   # node dependencies for pdf tool
  install.sh                       # installation script
  README.md                        # this file
```

---

## customization

each skill is a single markdown file. edit directly:

- **change the copy voice:** edit `.claude/skills/residency-copy/SKILL.md` -- all voice rules and learned preferences are inline
- **change the design system:** edit `.claude/skills/design/references/design-system.md` -- this is the single source of truth for all visual output
- **change the coding process:** edit `.claude/skills/coding/SKILL.md` -- phases, safety rules, and stuck protocol are all inline

skills are version-controlled. changes are tracked in git like any other file.

---

## origin

these skills are ports of the kanban agent system prompts from the residency's automation infrastructure. the kanban agents run as autonomous subprocesses; these skills bring the same methodology into interactive claude code sessions.

| original agent | skill |
|---------------|-------|
| `residency-copy-agent` | `residency-copy` |
| `design-agent` | `design` |
| `coding-agent` | `coding` |
