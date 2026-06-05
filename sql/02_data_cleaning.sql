-- =============================================================================
-- 02_data_cleaning.sql
-- Clean the raw layoffs.fyi export into an analysis-ready table.
-- Real-world data is messy: blanks, text-as-number, 'NULL' strings, casing.
-- =============================================================================

-- ---------------------------------------------------------------------------
-- 1. AUDIT (run first to see what you're dealing with)
-- ---------------------------------------------------------------------------
SELECT COUNT(*) AS total_rows FROM layoffs_raw;

-- How many rows are missing the headline number?
SELECT
    SUM(CASE WHEN total_laid_off IN ('', 'NULL') OR total_laid_off IS NULL THEN 1 ELSE 0 END) AS missing_count,
    SUM(CASE WHEN percentage_laid_off IN ('', 'NULL') OR percentage_laid_off IS NULL THEN 1 ELSE 0 END) AS missing_pct
FROM layoffs_raw;

-- Inconsistent country/industry labels?
SELECT DISTINCT country FROM layoffs_raw ORDER BY country;

-- ---------------------------------------------------------------------------
-- 2. BUILD the clean table (typed, trimmed, deduped)
-- ---------------------------------------------------------------------------
CREATE TABLE layoffs AS
SELECT
    TRIM(company)                                           AS company,
    TRIM(location)                                          AS location,
    TRIM(industry)                                          AS industry,
    CASE WHEN total_laid_off IN ('', 'NULL') THEN NULL
         ELSE CAST(total_laid_off AS INTEGER) END           AS total_laid_off,
    CASE WHEN percentage_laid_off IN ('', 'NULL') THEN NULL
         ELSE CAST(percentage_laid_off AS REAL) END         AS percentage_laid_off,
    -- normalise date to ISO (layoffs.fyi already uses YYYY-MM-DD, guard anyway)
    CASE WHEN date IN ('', 'NULL') THEN NULL
         ELSE substr(date, 1, 10) END                       AS date,
    TRIM(stage)                                             AS stage,
    -- standardise a couple of known country variants
    CASE
        WHEN TRIM(country) IN ('United States','USA','US') THEN 'United States'
        WHEN TRIM(country) IN ('United Kingdom','UK')      THEN 'United Kingdom'
        ELSE TRIM(country) END                              AS country,
    CASE WHEN funds_raised_millions IN ('', 'NULL') THEN NULL
         ELSE CAST(funds_raised_millions AS REAL) END       AS funds_raised_millions
FROM layoffs_raw
WHERE company IS NOT NULL AND TRIM(company) <> '';

-- ---------------------------------------------------------------------------
-- 3. DERIVE helper columns for time analysis (year, month)
-- ---------------------------------------------------------------------------
ALTER TABLE layoffs ADD COLUMN layoff_year  INTEGER;
ALTER TABLE layoffs ADD COLUMN layoff_month TEXT;
UPDATE layoffs SET layoff_year  = CAST(substr(date,1,4) AS INTEGER) WHERE date IS NOT NULL;
UPDATE layoffs SET layoff_month = substr(date,1,7) WHERE date IS NOT NULL;  -- YYYY-MM

-- ---------------------------------------------------------------------------
-- 4. AI ATTRIBUTION
-- ---------------------------------------------------------------------------
-- 4a. Option A — join the sourced lookup (preferred). Defaults to 'No'.
ALTER TABLE layoffs ADD COLUMN ai_related TEXT DEFAULT 'No';
UPDATE layoffs
SET ai_related = 'Yes'
WHERE company IN (SELECT company FROM ai_companies WHERE ai_related = 'Yes');

-- 4b. Option B — transparent heuristic flag (clearly an ESTIMATE).
--     Recent (2025-2026) + large cut + mature/profitable stage.
ALTER TABLE layoffs ADD COLUMN ai_related_estimate TEXT;
UPDATE layoffs
SET ai_related_estimate = CASE
    WHEN layoff_year >= 2025
     AND total_laid_off >= 500
     AND stage IN ('Post-IPO','Acquired')
    THEN 'Likely' ELSE 'Unlikely' END;

-- ---------------------------------------------------------------------------
-- 5. VERIFY
-- ---------------------------------------------------------------------------
SELECT
    COUNT(*)                                  AS clean_rows,
    SUM(total_laid_off)                       AS total_people,
    MIN(date) AS first_date, MAX(date) AS last_date,
    SUM(CASE WHEN ai_related='Yes' THEN 1 ELSE 0 END) AS ai_flagged_rows
FROM layoffs;
