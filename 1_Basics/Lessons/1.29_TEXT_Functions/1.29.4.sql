SELECT
    job_id,
    COALESCE(job_schedule_type, 'Not Specified') AS 'Not Specified'
FROM
    job_postings_fact
LIMIT 20;