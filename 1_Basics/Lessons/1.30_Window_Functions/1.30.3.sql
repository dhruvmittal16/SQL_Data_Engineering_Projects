SELECT
    job_id,
    skill_id,
    COUNT(job_id) OVER (
        PARTITION BY skill_id
    ) AS global_skill_count
FROM
    skills_job_dim
ORDER BY
    skill_id
LIMIT 1000;