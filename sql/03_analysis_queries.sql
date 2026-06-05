-- =============================================================================
-- 03_analysis_queries.sql
-- The analytical core. Each query answers one question and feeds one visual.
-- Run AFTER 01 (schema) and 02 (cleaning).
-- =============================================================================

-- ---------------------------------------------------------------------------
-- Q1. HEADLINE KPIs (cards)
-- ---------------------------------------------------------------------------
SELECT
    COUNT(*)                                        AS layoff_events,
    COUNT(DISTINCT company)                         AS companies,
    SUM(total_laid_off)                             AS people_laid_off,
    ROUND(AVG(percentage_laid_off)*100, 1)          AS avg_pct_workforce,
    SUM(CASE WHEN ai_related='Yes' THEN total_laid_off ELSE 0 END) AS ai_attributed_people
FROM layoffs;

-- ---------------------------------------------------------------------------
-- Q2. LAYOFFS OVER TIME (line) — the "AI era" acceleration 2023 -> 2026
-- ---------------------------------------------------------------------------
SELECT layoff_month,
       SUM(total_laid_off)                          AS people,
       COUNT(*)                                     AS events
FROM layoffs
WHERE layoff_month IS NOT NULL
GROUP BY layoff_month
ORDER BY layoff_month;

-- ---------------------------------------------------------------------------
-- Q3. YEAR-OVER-YEAR TOTALS (column) — quantify the trend
-- ---------------------------------------------------------------------------
SELECT layoff_year,
       SUM(total_laid_off)                          AS people,
       COUNT(*)                                     AS events
FROM layoffs
WHERE layoff_year IS NOT NULL
GROUP BY layoff_year
ORDER BY layoff_year;

-- ---------------------------------------------------------------------------
-- Q4. TOP COMPANIES BY PEOPLE LAID OFF (bar) — name names
-- ---------------------------------------------------------------------------
SELECT company,
       SUM(total_laid_off)                          AS people,
       COUNT(*)                                     AS rounds,
       MAX(ai_related)                              AS ai_related
FROM layoffs
GROUP BY company
ORDER BY people DESC
LIMIT 15;

-- ---------------------------------------------------------------------------
-- Q5. INDUSTRY BREAKDOWN (bar) — which sectors are hit hardest
-- ---------------------------------------------------------------------------
SELECT industry,
       SUM(total_laid_off)                          AS people,
       COUNT(*)                                     AS events
FROM layoffs
WHERE industry IS NOT NULL AND industry <> ''
GROUP BY industry
ORDER BY people DESC;

-- ---------------------------------------------------------------------------
-- Q6. AI-ATTRIBUTED vs NON-AI (the headline comparison)
-- ---------------------------------------------------------------------------
SELECT ai_related,
       COUNT(*)                                     AS events,
       SUM(total_laid_off)                          AS people,
       ROUND(100.0*SUM(total_laid_off) /
             (SELECT SUM(total_laid_off) FROM layoffs WHERE total_laid_off IS NOT NULL),1) AS pct_of_people
FROM layoffs
GROUP BY ai_related;

-- ---------------------------------------------------------------------------
-- Q7. AI-ATTRIBUTED SHARE OVER TIME (line) — is the AI share rising?
-- ---------------------------------------------------------------------------
SELECT layoff_month,
       SUM(CASE WHEN ai_related='Yes' THEN total_laid_off ELSE 0 END) AS ai_people,
       SUM(total_laid_off)                          AS all_people,
       ROUND(100.0*SUM(CASE WHEN ai_related='Yes' THEN total_laid_off ELSE 0 END)
             / NULLIF(SUM(total_laid_off),0),1)     AS ai_share_pct
FROM layoffs
WHERE layoff_month >= '2024-01'
GROUP BY layoff_month
ORDER BY layoff_month;

-- ---------------------------------------------------------------------------
-- Q8. GEOGRAPHY (map / bar) — layoffs by country
-- ---------------------------------------------------------------------------
SELECT country,
       SUM(total_laid_off)                          AS people,
       COUNT(*)                                     AS events
FROM layoffs
WHERE country IS NOT NULL AND country <> ''
GROUP BY country
ORDER BY people DESC
LIMIT 15;

-- ---------------------------------------------------------------------------
-- Q9. STAGE ANALYSIS — are mature (Post-IPO) firms cutting to fund AI capex?
-- ---------------------------------------------------------------------------
SELECT stage,
       COUNT(*)                                     AS events,
       SUM(total_laid_off)                          AS people,
       ROUND(AVG(percentage_laid_off)*100,1)        AS avg_pct
FROM layoffs
WHERE stage IS NOT NULL AND stage <> ''
GROUP BY stage
ORDER BY people DESC;
