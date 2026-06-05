# Data Source — where to get the real data

This project uses **real tech-layoff data**, not synthetic. Download it once, drop it
into the `data/` folder as `layoffs.csv`, and every SQL/Power BI step below works.

---

## Primary source: layoffs.fyi (the live tracker)

**https://layoffs.fyi** — the most-cited tech layoff tracker, updated continuously since
2020 and through 2026.

How to download:
1. Open https://layoffs.fyi
2. Scroll to the data table at the bottom. There's a **"Download Data"** link that opens a
   public Google Sheet / Airtable view.
3. **File → Download → Comma-separated values (.csv)** (Google Sheets) or **Download CSV**
   (Airtable).
4. Rename it to **`layoffs.csv`** and put it in this project's `data/` folder.

## Backup source: Kaggle (cleaner, ready-to-use CSV)

If the live export is fiddly, use a Kaggle mirror (same data, tidy columns). You'll need a
free Kaggle account → open the dataset → **Download**:
- **Tech layoffs 2020–2025** — https://www.kaggle.com/datasets/ulrikeherold/tech-layoffs-2020-2024
- **Layoffs Dataset** (updated regularly) — https://www.kaggle.com/datasets/swaptr/layoffs-2022

Rename the downloaded file to `layoffs.csv` in `data/`.

---

## The schema (9 columns)

The SQL and DAX in this project are written to these exact column names. If your download
uses slightly different headers (e.g. `Company` vs `company`), rename the headers in Excel
to match before loading — it takes 30 seconds.

| Column | Type | Meaning |
|--------|------|---------|
| `company` | text | Company that did the layoff |
| `location` | text | HQ city/region |
| `industry` | text | Sector (e.g. Retail, Finance, Consumer, Hardware) |
| `total_laid_off` | number | Number of employees laid off (may be blank) |
| `percentage_laid_off` | number | Share of workforce cut, 0–1 (may be blank) |
| `date` | date | Date of the layoff |
| `stage` | text | Funding stage (Seed, Series A…, Post-IPO, Acquired) |
| `country` | text | Country of HQ |
| `funds_raised_millions` | number | Total funding raised, US$ millions |

---

## The AI angle — important, read this

The base layoffs.fyi data does **not** include a "was this AI-driven?" flag — that
attribution comes from news reporting. To analyse the **AI** story honestly, you have two
options:

**Option A (recommended, sourced):** create a small lookup file `data/ai_companies.csv`
with two columns — `company`, `ai_related` (Yes/No) — by cross-referencing public
AI-layoff trackers:
- Programs.com AI-layoffs list: https://programs.com/resources/ai-layoffs/
- Tag the ~40–60 biggest companies that explicitly cited AI/automation. Everything else
  defaults to "No". The SQL joins this lookup so your AI numbers are **cited, not guessed.**

**Option B (heuristic, clearly labelled):** if you don't want to hand-tag, the SQL includes
a transparent rule-of-thumb flag (recent + large + Post-IPO/profitable company) labelled
explicitly as an *estimate*. Use this only as a talking point, and say so on the dashboard.

Either way, **be explicit on the dashboard about how "AI-related" is defined** — that
honesty is exactly what senior analysts are judged on, and it turns the "AI-washing" debate
into a feature of your project, not a weakness.

---

## Real 2026 context (for your README / talking points — all sourced)

- ~**142,000** tech layoffs in 2026 so far, **+33% YoY**; on pace toward ~370,000 for the year.
- Amazon, Microsoft, Alphabet & Meta committed ~**$700B** in 2026 capex, mostly AI compute.
- Of confirmed cuts, roughly **20–48%** were attributed by companies to AI/automation
  (estimates vary widely — a key analytical point).
- **Customer-support roles** were the most automated category (AI resolving 70–80% of tickets).
- Oxford Economics (Jan 2026): firms "don't appear to be replacing workers with AI on a
  significant scale" — the **"AI-washing"** counter-argument.

Sources: CNBC, TechTimes, Tom's Hardware, Oxford Economics (see README references).
