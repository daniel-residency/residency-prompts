# Residency Glassmorphism Design System

Complete specification for all visual output. This is the single source of truth for the design language.

---

## Fonts

```css
@import url('https://fonts.googleapis.com/css2?family=STIX+Two+Text:wght@400;700&family=Manrope:wght@400;600;700&display=swap');
```

- **STIX Two Text** (serif): headlines, numbers, section titles, north star values
- **Manrope** (sans-serif): body text, labels, descriptions, supporting information
- All text lowercase unless proper noun or acronym

### Type Scale

| Role | Font | Size | Weight |
|------|------|------|--------|
| Page titles | STIX Two Text | 36-44px | 700 |
| Card headlines, section titles | STIX Two Text | 22-28px | 700 |
| Panel titles, section labels | STIX Two Text | 16-18px | 700, color #8E8EA0 |
| Item titles, bold callouts | Manrope | 15-17px | 700 |
| Body text, descriptions | Manrope | 14-16px | 400, color #8E8EA0 |
| Micro labels | Manrope | 12-13px | 700, 0.5 opacity ink, letter-spacing 0.6px |

---

## Color Palette

| Name | Hex | Usage |
|------|-----|-------|
| Ink | #1A1A2E | All primary text, headlines. Never pure black. |
| Accent Blue | #7B8FD4 | Emphasis, chart primary, accent lines, positive pills |
| Soft Violet | #C5C0E8 | Secondary chart bars, negative pills, de-emphasized groupings |
| Mid Gray | #8E8EA0 | Descriptions, labels, supporting text, meta info |
| Frost | #F0F1F8 | Chart bar tracks, pill backgrounds, subtle fills |
| Background | #FAFAFD | Page base with radial gradient overlays |

---

## Background Gradient

```css
background: #FAFAFD;
background-image:
  radial-gradient(ellipse at 25% 8%, rgba(123, 143, 212, 0.09) 0%, transparent 55%),
  radial-gradient(ellipse at 75% 85%, rgba(197, 192, 232, 0.07) 0%, transparent 50%),
  linear-gradient(160deg, #FAFAFD 0%, #EEF0FA 40%, #F5F5FA 70%, #FAFAFD 100%);
```

---

## Glass System (4 Tiers)

### glass-strong (primary content -- scan layer)
```css
.glass-strong {
  background: rgba(255, 255, 255, 0.58);
  backdrop-filter: blur(32px) saturate(1.7);
  -webkit-backdrop-filter: blur(32px) saturate(1.7);
  border: 1px solid rgba(255, 255, 255, 0.6);
  box-shadow:
    0 4px 24px rgba(0, 0, 0, 0.05),
    0 0.5px 0 rgba(255, 255, 255, 0.8),
    inset 0 1.5px 0 rgba(255, 255, 255, 0.7),
    inset 0 -0.5px 0 rgba(0, 0, 0, 0.02);
  border-radius: 22px;
}
```

### glass-tint (emphasized sections -- callouts)
```css
.glass-tint {
  background: rgba(228, 238, 248, 0.3);
  backdrop-filter: blur(28px) saturate(1.5);
  -webkit-backdrop-filter: blur(28px) saturate(1.5);
  border: 1px solid rgba(255, 255, 255, 0.45);
  box-shadow:
    0 2px 16px rgba(123, 143, 212, 0.06),
    0 0.5px 0 rgba(255, 255, 255, 0.6),
    inset 0 1px 0 rgba(255, 255, 255, 0.5);
  border-radius: 20px;
}
```

### glass (standard containers -- supporting)
```css
.glass {
  background: rgba(255, 255, 255, 0.45);
  backdrop-filter: blur(24px) saturate(1.6);
  -webkit-backdrop-filter: blur(24px) saturate(1.6);
  border: 1px solid rgba(255, 255, 255, 0.5);
  box-shadow:
    0 2px 20px rgba(0, 0, 0, 0.04),
    0 0.5px 0 rgba(255, 255, 255, 0.7),
    inset 0 1px 0 rgba(255, 255, 255, 0.6);
  border-radius: 20px;
}
```

### glass-receded (reference/background)
```css
.glass-receded {
  background: rgba(255, 255, 255, 0.3);
  backdrop-filter: blur(16px) saturate(1.3);
  -webkit-backdrop-filter: blur(16px) saturate(1.3);
  border: 1px solid rgba(255, 255, 255, 0.3);
  box-shadow:
    0 1px 10px rgba(0, 0, 0, 0.03),
    inset 0 0.5px 0 rgba(255, 255, 255, 0.4);
  border-radius: 18px;
}
```

---

## Spacing Tokens

| Token | Size |
|-------|------|
| Between sections | 18-24px |
| Grid gap | 14-18px |
| Card padding | 16-24px |
| Item spacing | 8-12px |
| Label to content | 6-8px |

---

## Components

### Metric / North Star Cards
- Container: glass-strong
- Micro label: 12-13px, 0.5 opacity ink
- Serif headline: 22-28px, weight 700
- Optional description: 14-16px, mid gray

### Signal Cards
- Container: glass-tint
- Always in pairs (positive + negative)
- Top label in accent blue or soft violet

### Bar Charts
- Horizontal only
- Rounded tracks: border-radius 50px
- Gradient fills:
  - Primary: `linear-gradient(90deg, #8FA3DE, #7B8FD4)`
  - Secondary: `linear-gradient(90deg, #D0CCF0, #C5C0E8)`
- Track background: Frost (#F0F1F8)

### Pills / Tags
- Rounded capsules: border-radius 50px
- Font size: 12-13px
- Positive: accent blue fill at 0.12 opacity, accent blue text
- Negative: violet fill at 0.2 opacity, violet text

### Dividers
- Gradient lines: `linear-gradient(90deg, transparent, #E0E0EA, transparent)`
- Height: 1px

---

## Layout

- Use CSS Grid for all layout
- Common grids: `1fr 1fr`, `7fr 3fr`, `repeat(3, 1fr)`, `repeat(4, 1fr)`
- Gap: 14-18px consistently
- No external dependencies (everything self-contained in one HTML file)

---

## Information Hierarchy

- **Scan layer** (top): glass-strong and glass-tint. What reader absorbs in 30 seconds.
- **Supporting layer** (below): glass and glass-receded. Detail for reference during discussion.
- Transition should feel like page gently falls away, not a hard boundary.
