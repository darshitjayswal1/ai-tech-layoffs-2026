-- =============================================================================
-- 01_create_schema.sql
-- AI-Driven Tech Layoffs 2026  |  Data: layoffs.fyi
-- Engine: SQLite-compatible (runs on Postgres/MySQL with minor tweaks)
-- =============================================================================

DROP TABLE IF EXISTS layoffs_raw;
DROP TABLE IF EXISTS layoffs;
DROP TABLE IF EXISTS ai_companies;

-- Raw staging table — load the CSV exactly as downloaded
CREATE TABLE layoffs_raw (
    company               TEXT,
    location              TEXT,
    industry              TEXT,
    total_laid_off        TEXT,   -- text first; cleaned to number in step 02
    percentage_laid_off   TEXT,
    date                  TEXT,
    stage                 TEXT,
    country               TEXT,
    funds_raised_millions TEXT
);

-- Optional AI-attribution lookup (see DATA_SOURCE.md, Option A)
-- company | ai_related (Yes/No)
CREATE TABLE ai_companies (
    company    TEXT,
    ai_related TEXT
);

-- Load (SQLite CLI):
--   .mode csv
--   .import --skip 1 data/layoffs.csv      layoffs_raw
--   .import --skip 1 data/ai_companies.csv  ai_companies
--
-- Postgres:  \copy layoffs_raw FROM 'data/layoffs.csv' CSV HEADER;
