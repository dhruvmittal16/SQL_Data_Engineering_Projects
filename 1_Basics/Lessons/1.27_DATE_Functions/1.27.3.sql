SELECT
    job_id,
    job_title_short,
    job_location,
    job_posted_date,
    EXTRACT(YEAR FROM job_posted_date) AS job_posted_year,
    EXTRACT(QUARTER FROM job_posted_date) AS job_posted_quarter,
    EXTRACT(MONTH FROM job_posted_date) AS job_posted_month,
    EXTRACT(DAY FROM job_posted_date) AS job_posted_day
FROM
    job_postings_fact
WHERE
    CAST(job_posted_date AS DATE) BETWEEN '2023-01-01' AND '2024-12-31'
ORDER BY
    RANDOM()
LIMIT 20;