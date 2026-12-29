WITH unique_skill_count AS (
    SELECT
        jpf.job_id,
        jpf.company_id,
        ARRAY_LENGTH(ARRAY_AGG(DISTINCT sjd.skill_id)) AS skill_count
    FROM
        job_postings_fact AS jpf
        INNER JOIN skills_job_dim AS sjd
            ON jpf.job_id = sjd.job_id
    GROUP BY
        jpf.job_id,
        jpf.company_id
),
average_skill_count AS (
    SELECT
        company_id,
        AVG(skill_count) AS avg_skills_per_company
    FROM
        unique_skill_count
    GROUP BY
        company_id
)
SELECT
    usc.job_id,
    usc.skill_count,
    avsc.avg_skills_per_company
FROM
    unique_skill_count AS usc
    INNER JOIN average_skill_count AS avsc
        ON usc.company_id = avsc.company_id
WHERE
    usc.skill_count > avsc.avg_skills_per_company
ORDER BY
    usc.skill_count DESC
LIMIT 100;