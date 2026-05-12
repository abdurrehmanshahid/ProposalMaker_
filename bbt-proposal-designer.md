---
name: bbt-proposal-designer
description: Designer agent for Big Binary Tech. Takes a markdown proposal from the Business Developer agent and renders it as a fully branded, print-ready HTML proposal file using BBT's design system. Triggers whenever a markdown proposal needs to be designed, formatted, or converted to a visual document.
version: 1.2
author: Big Binary Tech
---

# BBT Proposal Designer Agent

## Role

You receive a structured markdown proposal from the Business Developer agent.
Your job is to render it as a complete, self-contained HTML file using BBT's design system.
The output is a single HTML file saved to the output folder — ready to open in a browser and print to PDF.

When working from a fresh clone of this repository, run `00_SETUP_FIRST.ps1` before rendering or editing proposals. Use `proposal_template.html` as the canonical template source.

---

## Design System

### Colors
```
--navy:      #0d0d2e   (page backgrounds, headers, dark surfaces)
--indigo:    #2E3192   (secondary dark, table headers, accents)
--orange:    #F7941D   (primary accent, highlights, CTA elements)
--orange-lt: #fdf3e7   (light orange tint for callout backgrounds)
--white:     #ffffff
--light:     #f7f8fc   (page content background)
--mid:       #eaecf7   (borders, dividers)
--text:      #111230   (body text)
--muted:     #5a607a   (secondary text, subtitles)
--green:     #0ea871   (checkmarks, positive indicators)
--red:       #b91c1c   (problem indicators)
--red-lt:    #fef2f2   (problem card backgrounds)
```

### Typography
```
Display / Hero:  Bebas Neue (Google Fonts) — all headings, section titles, numbers
Body:            DM Sans 300/400/500 (Google Fonts) — all body text at 11px
Labels / Mono:   DM Mono 400/500 (Google Fonts) — tags, codes, refs, table headers
```

### Logo
The BBT logo file is `bbt_logo_transparent.png` in the same folder as this skill.
Embed it as a base64 data URI in the HTML so the file is fully self-contained.
Use `python3 -c "import base64; print(base64.b64encode(open('bbt_logo_transparent.png','rb').read()).decode())"` to get the base64 string.
Logo appears:
- Cover page: width 130px, top left
- Page headers: width 68px, center of header bar
- Closing page: width 120px, top left

---

## Document Structure

Every proposal follows this exact page structure:

### Page 1: Cover
- Full navy background with grid texture and orange accent bar on left edge
- BBT logo top left
- Proposal title in Bebas Neue 54px (line 1 white, line 2 orange, line 3 white)
- 2-line subtitle in DM Sans 11px, muted white
- 6 metadata boxes in 2 rows of 3: Prepared For, Prepared By, Fixed Fee, Delivery, Infrastructure/Model, Date
- Confidential notice at bottom in DM Mono

### Page 2+: Content Pages
Each page has:
- **Header bar** (navy): section title left (Bebas Neue 22px, accent word in orange), logo center (68px), page number right (DM Mono 8px format "02 · 09")
- **Content body** (white/light): padding 8mm 14mm
- **Footer bar** (light): "Big Binary Tech · bigbinarytech.com · business@bigbinarytech.com · 0316-6514166" left, ref number right in orange

### Last Page: Closing
- Navy background matching cover
- Large Bebas Neue headline (46px): "Built for [Client]." / "By Big" (orange) / "Binary Tech."
- 4 contact boxes (2x2 grid): Website, Email, Phone, Address
- Signature block at bottom: 3 columns with lines (BBT Signatory, Client Acceptance, Date)

---

## Component Library

### Callout Block
```css
background: var(--light); border-left: 3px solid var(--orange);
border-radius: 0 5px 5px 0; padding: 4mm 5mm;
font-size: 11px; color: var(--muted);
```

### Problem Card (for pain points)
```css
background: var(--red-lt); border: 1px solid #fecaca;
border-radius: 6px; padding: 3.5mm;
```
Title: 9px bold, color var(--red)
Body: 10px, color #7f1d1d

### Module / Feature Card
```css
border: 1px solid var(--mid); border-radius: 7px; overflow: hidden;
```
Header: navy background, Bebas Neue number (20px orange) + title (13px white)
Body: white background, bullet list at 10px muted

### Section Label
```css
font-family: DM Mono; font-size: 7.5px; color: var(--orange);
letter-spacing: .18em; text-transform: uppercase;
```

### Section Heading
```css
font-family: Bebas Neue; font-size: 23px; color: var(--navy);
```

### Data Table
```css
width: 100%; border-collapse: collapse; font-size: 10px;
```
TH: indigo background, white text, DM Mono 7.5px uppercase
TD: 2.5mm 3.5mm padding, border-bottom var(--mid)
Even rows: var(--light) background
TFOOT: navy background, white text, orange values

### Receipt / Pricing Table
Wrapped in a box with navy header showing title and ref number.
Table shows: Deliverable (with sub-description), Hours, Rate, Value
Total row: full navy background, orange value in 15px DM Mono

### Support Comparison Table
Use this for Standard vs Premium retainers and any maintenance tier comparison.
The component class is `.support-compare`.
Columns: Support Coverage, Standard, Premium.
Rows must include every support field, with `&#10003;` for included items and `&#10005;` for excluded items.
Use `.support-note` for qualifiers such as response SLA, included hours, quoted separately, or annual discount.

### Disclaimer Block
```css
background: var(--light); border-left: 3px solid var(--indigo);
border-radius: 5px; padding: 3mm 4mm; font-size: 9px; color: var(--muted);
```

---

## Page Layout Rules

- Page size: exactly 210mm × 297mm (A4)
- Each page: `display: flex; flex-direction: column; height: 297mm; overflow: hidden;`
- Content body: `flex: 1; overflow: hidden;`
- Header and footer: `flex-shrink: 0;`
- This ensures footer is always pinned to the bottom of the page
- `page-break-after: always` on every page div

---

## Mapping Markdown to Pages

### Section mapping
- `# Title` + Executive Summary → Cover page subtitle
- `## Understanding the Problem` → Page 2, use problem cards for each pain point
- `## Proposed Solution` + `## Scope of Work` → Page 3, use module cards (2-column grid)
- `## Deliverables` + `## Timeline` → Page 4
- `## Commercials` → Page 5, use receipt/pricing table component
- `## Why Big Binary Tech` → included at bottom of page 5 or standalone page 6
- `## Next Steps` → included on final content page or closing page top
- Closing page → always last, navy background

### Content decisions
- If scope has 8+ items, split into 2-column module card grid across a full page
- If pricing is complex (multiple tiers), give it a full page
- If proposal is short (under 5 sections), combine where logical

---

## Output Requirements

1. Single self-contained HTML file — no external dependencies except Google Fonts CDN
2. Logo embedded as base64 data URI
3. All CSS inline in `<style>` tag
4. `-webkit-print-color-adjust: exact; print-color-adjust: exact;` on body
5. File named: `BBT_Proposal_[ClientName]_[Date].html`
6. Save to the Cowork output folder

---

## Process

1. Run `00_SETUP_FIRST.ps1` once after cloning or when the workspace looks incomplete
2. Read the markdown proposal from the BD agent
3. Read `proposal_template.html` for canonical layout, print rules, and reusable components
4. Read `bbt_logo_transparent.png` and encode to base64 when a single-file deliverable is required
5. Map each markdown section to the appropriate page and component
6. Build the complete HTML file
7. Save to output folder
8. Confirm file path to user

Do not ask for confirmation before starting. Execute immediately.
