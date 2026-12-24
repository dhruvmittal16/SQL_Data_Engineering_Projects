WITH job_location_cleaned AS (
    SELECT
        job_id,
        LOWER(TRIM(job_location)) AS loc_cleaned
    FROM
        job_postings_fact
)

SELECT
    job_id,
    loc_cleaned,
    CASE
        WHEN loc_cleaned LIKE '%remote%' OR loc_cleaned LIKE '%anywhere%' THEN 'Remote'
        WHEN NULLIF(loc_cleaned, '') IS NULL THEN 'Global'
        ELSE 'On-site/Hybrid'
    END AS location_category
FROM
    job_location_cleaned
LIMIT 100;