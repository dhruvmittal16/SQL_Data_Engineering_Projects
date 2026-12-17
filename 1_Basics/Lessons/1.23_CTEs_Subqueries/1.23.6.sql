WITH core_skills AS (
    SELECT
        sd.skill_id,
        sd.type AS skill_type
    FROM
        skills_dim AS sd
    WHERE
        sd.type IN ('programming', 'databases')
)

SELECT
    cs.skill_type,
    COUNT(DISTINCT sjd.job_id) AS job_count
FROM
    skills_job_dim AS sjd
    INNER JOIN core_skills AS cs
        ON sjd.skill_id = cs.skill_id
GROUP BY
    cs.skill_type
ORDER BY
    job_count DESC;
