SELECT
    job_title,
    company_id,
    job_location
FROM
    work_mode_mart.remote_jobs
UNION ALL
SELECT
    job_title,
    company_id,
    job_location
FROM
    work_mode_mart.not_remote_jobs;

SELECT
    'remote_jobs' AS table_name,
    COUNT(*) AS record_count
FROM
    work_mode_mart.remote_jobs
UNION ALL
SELECT
    'not_remote_jobs' AS table_name,
    COUNT(*) AS record_count
FROM
    work_mode_mart.not_remote_jobs;