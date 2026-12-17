SELECT
    job_id,
    job_title_short,
    job_location
FROM
    job_postings_fact
WHERE 
    company_id IN(
        SELECT
            cd.company_id,
        FROM
            company_dim AS cd
        WHERE
            cd.name = 'Google'
    )   
    AND salary_year_avg > 100_000
ORDER BY salary_year_avg;
