WITH job_count_country AS(
    SELECT
        COUNT(job_id) AS country_count
    FROM
        data_jobs.job_postings_fact
    GROUP BY
        job_country
)

SELECT 
    job_id,
    job_title_short,
    job_location
FROM
    data_jobs.job_postings_fact
WHERE job_country IN (
    SELECT 
        job_country
    FROM 
        data_jobs.job_postings_fact
    GROUP BY 
        job_country
    HAVING 
        COUNT(job_id) > (
            SELECT 
                AVG(country_count)
            FROM 
                job_count_country
        )
)
ORDER BY
    job_country, job_id;
