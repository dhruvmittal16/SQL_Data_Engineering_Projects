-- Scenario 1 - Subquery in SELECT
-- Show each job's salary next to the overall market median

SELECT
    job_title_short,
    salary_year_avg,
    (
        SELECT MEDIAN(salary_year_avg)
        FROM job_postings_fact
    ) AS market_median_salary
FROM
    job_postings_fact
WHERE
    salary_year_avg IS NOT NULL
LIMIT 10;

-- Scenario 2 - Subquery in FROM
-- Stage only jobs that are remote before aggregating to determine the remote median salary per job

SELECT
    job_title_short,
    MEDIAN(salary_year_avg) AS median_salary,
    (
        SELECT MEDIAN(salary_year_avg)
        FROM job_postings_fact
        WHERE job_work_from_home = TRUE
    ) AS market_median_salary
FROM (
    SELECT 
        job_title_short,
        salary_year_avg
    FROM
        job_postings_fact
    WHERE
        job_work_from_home = TRUE
) AS clean_jobs
WHERE
    salary_year_avg IS NOT NULL
GROUP BY
    job_title_short
LIMIT 10;


-- Scenario 3 - Subquery in HAVING
-- Keep only job titles whose median salary is above the overall median

SELECT
    job_title_short,
    MEDIAN(salary_year_avg) AS median_salary,
    (
        SELECT MEDIAN(salary_year_avg)
        FROM job_postings_fact
        WHERE job_work_from_home = TRUE
    ) AS market_remote_median_salary
FROM (
    SELECT 
        job_title_short,
        salary_year_avg
    FROM
        job_postings_fact
    WHERE
        job_work_from_home = TRUE
) AS clean_jobs
GROUP BY
    job_title_short
HAVING
    MEDIAN(salary_year_avg) >(
        SELECT MEDIAN(salary_year_avg)
        FROM job_postings_fact
        WHERE job_work_from_home = TRUE
    )
LIMIT 10;

-- CTE Example
-- Compare how much more (or less) remote roles pay compared to onsite roles for each job title.
-- Use a CTE to calculate the median salary by title and work arrangement, then compare those medians

WITH title_median AS(
    SELECT
        job_title_short,
        job_work_from_home,
        MEDIAN(salary_year_avg)::INT AS median_salary
    FROM
        job_postings_fact
    WHERE
        job_country = 'India'
    GROUP BY
        job_title_short,
        job_work_from_home
)

SELECT
    rem.job_title_short,
    rem.median_salary AS remote_median_salary,
    ons.median_salary AS onsite_median_salary,
    (rem.median_salary - ons.median_salary) AS remote_premium
FROM
    title_median AS rem
    INNER JOIN title_median AS ons
        ON rem.job_title_short = ons.job_title_short
WHERE
    rem.job_work_from_home = TRUE
        AND ons.job_work_from_home = FALSE
ORDER BY
    remote_premium DESC;


-- Final Example
-- Identify job postings that have no assocaited skills before loading them into a data mart

SELECT *
FROM
    job_postings_fact AS tgt
WHERE NOT EXISTS(
    SELECT 1
    FROM skills_job_dim AS src
    WHERE tgt.job_id = src.job_id
)
ORDER BY
    job_id;

SELECT 5 NOT IN (1, 2, NULL);   -- returns NULL, not TRUE
SELECT 5 NOT IN (1, 2);         -- returns TRUE