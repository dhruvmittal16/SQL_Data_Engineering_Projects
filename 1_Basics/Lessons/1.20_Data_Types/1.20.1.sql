SELECT
    CAST(job_posted_date AS DATE) AS dt,
    COUNT(job_id) AS job_postings
FROM
    job_postings_fact AS jpf
WHERE
    jpf.job_posted_date::DATE = '2024-12-31' -- :: operator for casting only works  with DuckDB
GROUP BY
    dt;