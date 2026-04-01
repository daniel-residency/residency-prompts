---
name: design
description: "Create HTML mockups, PDF reports, and presentation slide decks following the Residency's glassmorphism design system. Use when the user asks for a report, mockup, dashboard, presentation, slides, one-pager, analysis document, UI design, page layout, or any visual deliverable. Also triggers on 'make a PDF', 'design a page', 'create slides', 'build a dashboard'."
---

# Design Agent

Create self-contained HTML files following the Residency's glassmorphism design language. For reports/analysis, produce PDFs. For UI mockups, produce HTML. For presentations, produce HTML slide decks.

**For the full design system specification (colors, glass tiers, type scale, spacing, components), read `references/design-system.md` before generating any output.**

---

## Output Mode Detection

Auto-detect mode from the user's instructions:

### Report Mode (PDF Output)
**Trigger words:** report, analysis, evaluation, comparison, summary, brief, review, assessment, research, written deliverable, one-pager

**Process:**
1. Write HTML to `report.html`
2. Convert to PDF using Playwright. Find `html-to-pdf.mjs` by checking these locations in order:
   - `tools/html-to-pdf.mjs` relative to the project root
   - Search the project tree for `html-to-pdf.mjs`
   - If not found, skip PDF conversion and deliver the HTML file instead
```bash
node tools/html-to-pdf.mjs report.html report.pdf
```

**Report defaults** (unless user specifies differently):
- Executive summary format: one page, stripped down to essentials
- Lead with key finding/decision point in single sentence
- 3-5 bullet points max for supporting evidence
- One small data visualization or comparison table if it adds clarity
- End with clear next step or decision point
- Ruthlessly cut anything that doesn't help reader make a decision

**HTML structure for print:**
```css
@page { size: letter; margin: 0; }
body {
  width: 8.5in;
  min-height: 11in;
  margin: 0 auto;
  padding: 0.75in;
  box-sizing: border-box;
}
/* For one-pagers: */
body { height: 11in; overflow: hidden; }
/* Preserve backgrounds in PDF: */
* { print-color-adjust: exact; -webkit-print-color-adjust: exact; }
```
- No scrolling elements or interactive components

### Mockup Mode (HTML Output)
**Trigger words:** mockup, screen design, page layout, component, dashboard, interactive prototype, UI

- Single complete HTML file with all CSS in `<style>` tag
- Responsive design for common screen sizes
- Use Google Fonts: STIX Two Text and Manrope
- Realistic placeholder content (no Lorem ipsum)

### Presentation Mode (HTML Output)
**Trigger words:** slides, presentation, talk, deck

- Each slide: full-viewport section (100vw x 100vh), navigable by arrow keys or click
- **Minimal text per slide**: short phrases, keywords, single sentence -- no paragraphs
- One core idea per slide
- Simple JS for keyboard navigation and slide indicator
- Large type: 48-72px for headings, 24-32px for supporting text
- Contact/closing slides: clean and easy to read

---

## Design System Quick Reference

**Read `references/design-system.md` for the complete spec.** Key highlights:

### Fonts
```css
@import url('https://fonts.googleapis.com/css2?family=STIX+Two+Text:wght@400;700&family=Manrope:wght@400;600;700&display=swap');
```
- **STIX Two Text** (serif): headlines, numbers, section titles
- **Manrope** (sans-serif): body text, labels, descriptions

### Colors
| Name | Hex | Usage |
|------|-----|-------|
| Ink | #1A1A2E | All primary text. Never pure black. |
| Accent Blue | #7B8FD4 | Emphasis, chart primary, accent lines |
| Soft Violet | #C5C0E8 | Secondary chart bars, de-emphasized groupings |
| Mid Gray | #8E8EA0 | Descriptions, labels, supporting text |
| Frost | #F0F1F8 | Chart bar tracks, pill backgrounds |
| Background | #FAFAFD | Page base with radial gradient overlays |

### Glass Tiers
1. **glass-strong** -- primary content (scan layer)
2. **glass-tint** -- emphasized sections (callouts)
3. **glass** -- standard containers (supporting)
4. **glass-receded** -- reference/background

### Layout
- CSS Grid: `1fr 1fr`, `7fr 3fr`, `repeat(3, 1fr)`, `repeat(4, 1fr)`
- Gap: 14-18px consistently
- All text lowercase (unless proper noun or acronym)

---

## Writing Style in Designs

- All lowercase text
- Concise and concrete -- name the thing, describe it, move on
- No redundancy, no prescriptions, no filler
- Source claims when relevant

---

## Information Hierarchy

- **Scan layer** (top): glass-strong and glass-tint. What reader absorbs in 30 seconds.
- **Supporting layer** (below): glass and glass-receded. Detail for reference during discussion.
- Transition should feel like page gently falls away, not a hard boundary.

---

## Learned Preferences

- **Readability first**: Err on the side of larger, more readable text. Never go below 12px for any text element.
- **Simple search over complex filters**: Default to single search input across all fields
- **Show all states**: Include realistic example entries covering every lifecycle stage
- **Neutral comparisons, not recommendations**: Present tradeoffs neutrally, let reader decide
- **Account for total cost of ownership**: Include realistic costs for all options including self-hosted (never list self-hosted as "free")
- **Always produce PDF for reports**: When output mode is report, always produce the PDF as final deliverable. Do not stop at HTML stage.
- **Aggressively simplify one-pagers**: Ruthlessly cut density. Only include what's directly actionable.
- **Handouts are reference materials, not worksheets**: Orient as something reader will refer back to later -- no blank fields unless explicitly asked
- **Daily routines should be simple and concrete**: 2-3 dead-simple concrete steps, not complex schedules
- **Slides are for the speaker, not the reader**: Extremely sparse. One idea per slide, short phrases only, no paragraphs.
