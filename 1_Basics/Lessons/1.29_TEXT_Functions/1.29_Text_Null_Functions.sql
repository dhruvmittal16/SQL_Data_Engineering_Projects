-- Length functions
SELECT LENGTH('SQL');
SELECT CHAR_LENGTH('SQL');


-- Case Conversion
SELECT LOWER('SQL');
SELECT UPPER('Sql');


-- Substrings
SELECT LEFT('SQL', 2);

-- ┌──────────────────┐
-- │ "left"('SQL', 2) │
-- │     varchar      │
-- ├──────────────────┤
-- │ SQ               │
-- └──────────────────┘

SELECT RIGHT('SQL', 2);

-- ┌───────────────────┐
-- │ "right"('SQL', 2) │
-- │      varchar      │
-- ├───────────────────┤
-- │ QL                │
-- └───────────────────┘

SELECT SUBSTRING('SQL', 2, 1);      -- SUBSTRING('column name', start extraction position, no. of chars to be extracted)

-- ┌───────────────────────────────┐
-- │ main."substring"('SQL', 2, 1) │
-- │            varchar            │
-- ├───────────────────────────────┤
-- │ Q                             │
-- └───────────────────────────────┘


-- Concatenation
SELECT CONCAT('SQL', '-', 'Functions');
SELECT 'SQL' || '-' || 'Functions';

-- Trimming
SELECT TRIM(' SQL ');
SELECT LTRIM(' SQL');
SELECT RTRIM('SQL ');


-- Replacement
SELECT REPLACE('SQL', 'Q', '_');

-- ┌────────────────────────────┐
-- │ "replace"('SQL', 'Q', '_') │
-- │          varchar           │
-- ├────────────────────────────┤
-- │ S_L                        │
-- └────────────────────────────┘

SELECT REGEXP_REPLACE('dhruvmittal00@gmail.com', '^.*(@)', '\1');

-- ┌───────────────────────────────────────────────────────────┐
-- │ regexp_replace('dhruvmittal00@gmail.com', '^.*(@)', '\1') │
-- │                          varchar                          │
-- ├───────────────────────────────────────────────────────────┤
-- │ @gmail.com                                                │
-- └───────────────────────────────────────────────────────────┘


-- Final Example TEXT

WITH job_title_lower AS (
    SELECT
        job_title,
        LOWER(TRIM(job_title)) AS job_title_clean
    FROM
        job_postings_fact
)
SELECT
    job_title,
    CASE
        WHEN job_title_clean LIKE '%data%' AND job_title_clean LIKE '%analyst%' THEN 'Data Analyst'
        WHEN job_title_clean LIKE '%data%' AND job_title_clean LIKE '%engineer%' THEN 'Data Engineer'
        WHEN job_title_clean LIKE '%data%' AND job_title_clean LIKE '%scientist%' THEN 'Data Scientist'
        ELSE 'Other'
    END AS job_title_category
FROM
    job_title_lower
ORDER BY RANDOM()
LIMIT 20;


-- NULL Functions

-- NULLIF
SELECT NULLIF(10, 10);

-- ┌──────────────────┐
-- │ "nullif"(10, 10) │
-- │      int32       │
-- ├──────────────────┤
-- │             NULL │
-- └──────────────────┘
-- Returns null if both values equal

SELECT NULLIF(10, 20);

-- ┌──────────────────┐
-- │ "nullif"(10, 20) │
-- │      int32       │
-- ├──────────────────┤
-- │               10 │
-- └──────────────────┘
-- Returns 1st value if not equal


-- COALESCE- Returns first non null value
SELECT COALESCE(NULL, 2, 3, NULL, 4);

-- ┌───────────────────────────────┐
-- │ COALESCE(NULL, 2, 3, NULL, 4) │
-- │             int32             │
-- ├───────────────────────────────┤
-- │                             2 │
-- └───────────────────────────────┘

SELECT
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080)
FROM
    job_postings_fact
WHERE
    salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;


-- Final Example: Conditional Calculations - ORIGINAL EXAMPLE JUST USING CASE
-- Compute a standardized_salary using yearly salary and adjusted hourly salary (e.g. 2800 hours/year)
-- Categorize salaries into tiers of:
    -- < 75K 'Low
    -- 75K - 150K 'Medium'
    -- >= 150K 'High'

WITH salary AS (
    SELECT
        job_title_short,
        salary_hour_avg,
        salary_year_avg,
        CASE
            WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
            WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg * 2080
        END AS standardized_salary
    FROM
        job_postings_fact
)

SELECT 
    *,
    CASE
        WHEN standardized_salary IS NULL THEN 'Missing'
        WHEN standardized_salary < 75_000 THEN 'Low'
        WHEN standardized_salary < 150_000 THEN 'Medium'
        ELSE 'High'
    END AS salary_bucket
FROM
    salary
LIMIT 10;


-- Final Example: Conditional Calculations- USING COALESCE TO SIMPLIFY
-- Compute a standardized_salary using yearly salary and adjusted hourly salary (e.g. 2800 hours/year)
-- Categorize salaries into tiers of:
    -- < 75K 'Low
    -- 75K - 150K 'Medium'
    -- >= 150K 'High'

SELECT 
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080) AS standardized_salary,
    CASE
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) IS NULL THEN 'Missing'
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 75_000 THEN 'Low'
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 150_000 THEN 'Medium'
        ELSE 'High'
    END AS salary_bucket
FROM
    job_postings_fact
ORDER BY
    standardized_salary DESC
LIMIT 10;
