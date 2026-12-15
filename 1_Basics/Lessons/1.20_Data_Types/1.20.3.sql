SELECT
    job_title_short,
    CAST(AVG(salary_hour_avg * 40 * 52) AS DECIMAL(10,2)) AS salary_hour_annual,
    CAST(AVG(salary_hour_avg * 40 * 52) AS INT) AS salary_hour_annual_zero_decimals
FROM 
    job_postings_fact
WHERE
    job_country = 'United States'
    AND salary_hour_avg IS NOT NULL
GROUP BY
    job_title_short
ORDER BY
    salary_hour_annual DESC;