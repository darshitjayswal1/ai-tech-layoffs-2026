# Power BI — DAX Measures (AI Tech Layoffs 2026)

Load `data/layoffs.csv` via **Get Data → Text/CSV**. Do the cleaning from
`sql/02_data_cleaning.sql` in Power Query (set types, replace `NULL`/blank, add
`layoff_year` / `layoff_month`). Create a `_Measures` table and add these.

> If you used the AI lookup (`ai_companies.csv`), load it too and merge on `company`
> in Power Query, or create the `ai_related` column with a DAX LOOKUPVALUE.

---

## Base measures

```DAX
Layoff Events = COUNTROWS ( layoffs )
```
```DAX
Companies = DISTINCTCOUNT ( layoffs[company] )
```
```DAX
People Laid Off = SUM ( layoffs[total_laid_off] )
```
```DAX
Avg % Workforce Cut = AVERAGE ( layoffs[percentage_laid_off] )
-- format as Percentage, 1 decimal
```

## AI-attribution measures

```DAX
AI People Laid Off =
CALCULATE ( [People Laid Off], layoffs[ai_related] = "Yes" )
```
```DAX
AI Share of Layoffs =
DIVIDE ( [AI People Laid Off], [People Laid Off] )
-- format as Percentage. This is the headline number of the project.
```
```DAX
Non-AI People Laid Off =
CALCULATE ( [People Laid Off], layoffs[ai_related] = "No" )
```

## Time-intelligence (trend)

```DAX
People (Selected Year) = [People Laid Off]   -- use with a Year slicer
```
```DAX
YoY People Change =
VAR CurrentYr = [People Laid Off]
VAR PriorYr =
    CALCULATE ( [People Laid Off],
        FILTER ( ALL ( layoffs[layoff_year] ),
                 layoffs[layoff_year] = MAX ( layoffs[layoff_year] ) - 1 ) )
RETURN CurrentYr - PriorYr
```
```DAX
YoY % Change = DIVIDE ( [YoY People Change], [People Laid Off] - [YoY People Change] )
```

## Dynamic narrative (polish)

```DAX
AI Headline =
"AI-attributed cuts: " & FORMAT ( [AI People Laid Off], "#,0" ) &
" people (" & FORMAT ( [AI Share of Layoffs], "0.0%" ) & " of total)"
```

---

## Calculated columns (on the `layoffs` table, if not done in Power Query)

```DAX
Layoff Year = YEAR ( layoffs[date] )
```
```DAX
Layoff Month = FORMAT ( layoffs[date], "YYYY-MM" )
```
```DAX
Size Band =
SWITCH ( TRUE (),
    layoffs[total_laid_off] < 100,  "<100",
    layoffs[total_laid_off] < 500,  "100-499",
    layoffs[total_laid_off] < 1000, "500-999",
    "1000+" )
```
