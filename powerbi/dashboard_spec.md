# Power BI Dashboard — Build Spec (AI Tech Layoffs 2026)

A **3-page** report. Theme: import `powerbi/layoffs_theme.json` first (dark, news-style
with an amber/red alert accent). Palette: slate base, **amber `#F2A93B`** for emphasis,
**red `#E5534B`** for AI-attributed, **slate-blue `#5B8DEF`** for non-AI.

Canvas: 16:9, 1280×720.

---

## Global elements (every page)

- **Header band** (slate `#1B2735`) with white title + subtitle "Source: layoffs.fyi · YYYY-MM".
- **Slicer panel (left):** `layoff_year`, `country`, `industry`, `ai_related`.
- Page navigator: Overview / Trend / AI Lens.

---

## Page 1 — Overview  *(question: how big is the 2026 layoff wave?)*

**KPI cards:**

| Card | Measure |
|------|---------|
| People Laid Off | `[People Laid Off]` |
| Layoff Events | `[Layoff Events]` |
| Companies | `[Companies]` |
| Avg % Workforce Cut | `[Avg % Workforce Cut]` |
| AI Share of Layoffs | `[AI Share of Layoffs]` (red) |

**Visuals:**
1. **Layoffs over time** (line, `Layoff Month` × `People Laid Off`). *Q2.*
2. **Top 15 companies** (bar, `company` × `People Laid Off`, color by `ai_related`). *Q4.*
3. **Industry breakdown** (bar). *Q5.*
4. **Insight text box** — one-line takeaway with a real figure.

---

## Page 2 — The Trend  *(question: is this accelerating, and where?)*

1. **Year-over-year people** (column, `layoff_year` × `People Laid Off`) with a `YoY % Change`
   card beside it. *Q3.*
2. **Layoffs by country** (Map or bar, `country` × `People Laid Off`). *Q8.*
3. **Stage analysis** (bar, `stage` × `People Laid Off`) — the "Post-IPO firms cutting to
   fund AI capex" angle. *Q9.*
4. **Size-band distribution** (column, `Size Band`).

---

## Page 3 — The AI Lens  *(the differentiator — handle honestly)*

1. **AI vs Non-AI split** (donut or 100% stacked bar, `ai_related` × `People Laid Off`). *Q6.*
2. **AI share over time** (line, `Layoff Month` × `AI Share of Layoffs`) — is the AI share
   rising? *Q7.*
3. **AI-attributed top companies** (bar filtered to `ai_related = Yes`).
4. **Definition callout (REQUIRED):** a text box stating exactly how "AI-related" is
   defined and sourced (lookup from Programs.com / company statements). Add the Oxford
   Economics "AI-washing" counter-point. *This honesty is the project's strongest signal.*

---

## Polish checklist

- [ ] Import the theme first; keep red reserved for AI-attributed only.
- [ ] Sort time axes ascending; sort bars by value descending.
- [ ] Data labels with thousands separators (no "142000.0").
- [ ] One insight text box per page.
- [ ] A "Reset filters" bookmark button.
- [ ] Source citation visible on every page (credibility).
- [ ] Publish to Power BI Service → "Publish to web" for a live link.

---

## Honesty note (put a version of this on the dashboard)

> "AI-related" reflects layoffs where the company **publicly cited AI/automation**, compiled
> from news trackers — not every cut here is proven to be AI-caused. Oxford Economics (Jan
> 2026) argues firms aren't yet replacing workers with AI at scale. This dashboard
> distinguishes **attribution** from **causation** deliberately.

That single paragraph is what separates an analyst from a chart-maker.
