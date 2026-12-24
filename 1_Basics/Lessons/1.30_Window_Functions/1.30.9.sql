WITH job_date_freq AS (
    SELECT
        company_id,
        job_posted_date,
        LAG(job_posted_date) OVER(
            PARTITION BY company_id
            ORDER BY job_posted_date
        ) AS prev_date
    FROM
        job_postings_fact
)

SELECT
    company_id,
    job_posted_date,
    prev_date,
    (job_posted_date - prev_date) AS days_between_postings
FROM
    job_date_freq
WHERE
    prev_date IS NOT NULL
ORDER BY
    company_id,
    job_posted_date
LIMIT 1000;