# AI-Driven Tech Layoffs 2026 — Power BI + SQL

**Author:** Darshit Jayswal · [LinkedIn](https://www.linkedin.com/in/darshitjayswal) · darshitjayswal1@gmail.com
**Tools:** Power BI (DAX, Power Query) · SQL (CTEs, window functions) · Real data from layoffs.fyi

> A data analysis of the 2026 tech-layoff wave using **real, public data from
> layoffs.fyi**. It quantifies the scale of the cuts, tracks the acceleration through the
> "AI capex" era, and tackles the question dominating the headlines: **how much of this is
> actually AI — and how much is "AI-washing"?**

## Dashboard preview

**Page 1 — Overview**
![Overview dashboard page, part 1](images/overview-1.png)
![Overview dashboard page, part 2](images/overview-2.png)

**Page 2 — The Trend**
![Trend dashboard page](images/trend.png)

---

## 1. Why this project

In 2026, tech layoffs became the business story of the year: roughly **142,000 cuts so
far — up 33% on 2025** — even as Amazon, Microsoft, Alphabet and Meta committed about
**$700 billion** to AI infrastructure. Companies increasingly cite AI and automation as the
reason. But Oxford Economics countered (Jan 2026) that firms "don't appear to be replacing
workers with AI on a significant scale," raising the **"AI-washing"** question: is AI the
cause, or the cover story for ordinary cost-cutting?

This project uses real layoff data to separate **what we can measure** (who cut, when, how
many, where) from **what is merely claimed** (AI attribution) — exactly the kind of careful,
evidence-first analysis hiring managers look for.

## 2. Data

Real data from **[layoffs.fyi](https://layoffs.fyi)** (the standard tech-layoff tracker),
one row per layoff event with 9 fields: company, location, industry, total_laid_off,
percentage_laid_off, date, stage, country, funds_raised_millions. See
[`DATA_SOURCE.md`](DATA_SOURCE.md) for the download link and schema.

AI attribution is added through a **sourced lookup** (`data/ai_companies.csv`) built from
public AI-layoff trackers — so every "AI-related" figure is traceable, not invented.

## 3. Approach

| Step | What | File |
|------|------|------|
| 1. Schema & load | Staging table for the raw CSV | `sql/01_create_schema.sql` |
| 2. Clean | Type conversion, NULL handling, country standardisation, derive year/month | `sql/02_data_cleaning.sql` |
| 3. Analyse | 9 questions: KPIs, trend, YoY, top companies, industries, AI split, AI-over-time, geography, stage | `sql/03_analysis_queries.sql` |
| 4. Model & DAX | KPIs, AI share, YoY measures | `powerbi/DAX_measures.md` |
| 5. Dashboard | 3-page report (Overview / Trend / AI Lens) | `powerbi/dashboard_spec.md` |

## 4. Key questions answered

- **How big is the 2026 wave** vs prior years, by month and by year?
- **Who is cutting the most** (top companies) and in **which industries**?
- **Where** are the cuts concentrated (geography, funding stage)?
- **What share is AI-attributed**, and is that share **rising over time**?
- **AI cause vs cover:** how does company-claimed AI attribution compare with independent
  assessments of whether the work was actually automated?

> Fill these in with your computed numbers after building — e.g. *"AI-attributed cuts make
> up X% of 2026 layoffs, concentrated in customer-support-heavy firms."*

## 5. The honesty principle (this project's edge)

The dashboard **explicitly defines "AI-related" as company-claimed attribution**, not proven
causation, and surfaces the Oxford Economics counter-argument on the same page. Distinguishing
attribution from causation — and saying so on the canvas — is the single thing that makes this
read like senior analysis rather than a chart dump.

## 6. How to reproduce

```text
1. Download real data  -> see DATA_SOURCE.md -> save as data/layoffs.csv
2. (optional) build data/ai_companies.csv from public AI-layoff trackers
3. Run SQL 01 -> 02 -> 03 (SQLite / Postgres)
4. Power BI: Get Data -> data/layoffs.csv -> clean in Power Query
   -> add measures (DAX_measures.md) -> build 3 pages (dashboard_spec.md)
   -> import powerbi/layoffs_theme.json for styling
```

## 7. Repository structure

```
ai-tech-layoffs-2026/
├── README.md
├── DATA_SOURCE.md
├── data/                      <- put layoffs.csv (+ optional ai_companies.csv) here
├── sql/
│   ├── 01_create_schema.sql
│   ├── 02_data_cleaning.sql
│   └── 03_analysis_queries.sql
├── powerbi/
│   ├── DAX_measures.md
│   ├── dashboard_spec.md
│   └── layoffs_theme.json
└── images/                    <- dashboard screenshots
```

## References

- CNBC — *20K job cuts at Meta, Microsoft raise AI labor-crisis concern* (Apr 2026)
- TechTimes — *Tech layoffs reach 142,000 in 2026; firms cut to fund $700B AI* (May 2026)
- Tom's Hardware — *Tech industry lays off ~80,000 in Q1 2026; ~50% AI-attributed*
- Oxford Economics (Jan 2026) — firms "not replacing workers with AI at scale"
- Data: layoffs.fyi

---

*Built to show evidence-first analytical thinking on a live, high-profile topic: framing the
question, sourcing real data, defining metrics honestly, and separating claim from proof.*
