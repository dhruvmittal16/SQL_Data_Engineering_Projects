WITH unique_skill_count AS (
    SELECT
        jpf.company_id,
        ARRAY_LENGTH(ARRAY_AGG(DISTINCT sjd.skill_id)) skill_count
    FROM
        job_postings_fact AS jpf
        INNER JOIN skills_job_dim AS sjd
            ON jpf.job_id = sjd.job_id
    GROUP BY
        jpf.company_id
),
rank_company AS (
    SELECT
        cd.name AS company_name,
        usc.skill_count AS skill_count,
        DENSE_RANK () OVER(
            ORDER BY skill_count DESC
        ) AS diversity_rank
    FROM
        company_dim AS cd
        INNER JOIN unique_skill_count AS usc
            ON cd.company_id = usc.company_id
)

SELECT *
FROM
    rank_company
WHERE
    diversity_rank <= 10;