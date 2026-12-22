SELECT
    job_posted_date,
    job_posted_date::DATE AS date,
    job_posted_date::TIME AS time,
    job_posted_date::TIMESTAMP AS timestamp,
    job_posted_date::TIMESTAMPTZ AS timestamptz
FROM
    job_postings_fact
LIMIT 10;


-- EXTRACT()

SELECT
    EXTRACT(YEAR FROM job_posted_date) AS job_posted_year,
    EXTRACT(MONTH FROM job_posted_date) AS job_posted_month,
    COUNT(job_id) AS job_count
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Engineer'
GROUP BY
    job_posted_year,
    job_posted_month
ORDER BY
    job_posted_year,
    job_posted_month;


-- DATE_TRUNC()

SELECT
    job_posted_date,
    DATE_TRUNC('month', job_posted_date) AS job_posted_month
FROM
    job_postings_fact
ORDER BY RANDOM()
LIMIT 10;


SELECT
    DATE_TRUNC('month', job_posted_date) AS job_posted_month,
    COUNT(job_id) AS job_count
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Engineer' AND
    EXTRACT(YEAR FROM job_posted_date) = 2024
GROUP BY
    job_posted_month
ORDER BY
    job_posted_month;


SELECT '2026-12-21 00:00:00+00'::TIMESTAMPTZ AT TIME ZONE 'IST';

SELECT
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'IST'
FROM
    job_postings_fact
LIMIT 10;