SELECT
    cd.name AS company_name,
    CASE
        WHEN jpf.salary_year_avg >= 100_000 THEN '1: $100,000+'
        WHEN jpf.salary_year_avg >= 75_000 THEN '2: $75,000+'
        WHEN jpf.salary_year_avg >= 50_000 THEN '3: $50,000+'
        WHEN jpf.salary_year_avg >= 25_000 THEN '4: $25,000+'
        ELSE '5: Less than $25,000'
    END AS salary_range,
    COUNT(jpf.job_id) AS job_count,
FROM
    job_postings_fact AS jpf
    INNER JOIN company_dim AS cd
        ON jpf.company_id = cd.company_id
WHERE
    job_title_short = 'Data Engineer'
    AND (job_title LIKE '%Entry%' OR job_title LIKE '%Junior%')
    AND salary_year_avg IS NOT NULL
GROUP BY
    cd.name,
    salary_range
ORDER BY
    salary_range ASC, 
    job_count DESC;