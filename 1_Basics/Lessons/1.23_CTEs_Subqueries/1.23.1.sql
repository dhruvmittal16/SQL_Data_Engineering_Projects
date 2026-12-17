-- Subquery
SELECT *
FROM (
    SELECT
        job_id,
        job_title_short,
        salary_year_avg
    FROM
        job_postings_fact
    WHERE
        job_work_from_home = TRUE
) AS job_postings_wfh
LIMIT 10;

-- CTE
WITH job_postings_wfh AS (
    SELECT
        job_id,
        job_title_short,
        salary_year_avg
    FROM
        job_postings_fact
    WHERE
        job_work_from_home = TRUE
)

SELECT *
FROM job_postings_wfh
LIMIT 10;