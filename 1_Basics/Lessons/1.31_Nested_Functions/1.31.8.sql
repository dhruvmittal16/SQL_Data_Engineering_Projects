WITH company_salary AS (
    SELECT  
        company_id,
        AVG(salary_year_avg) AS average_salary,
        ARRAY_AGG(salary_year_avg) AS salary_list
    FROM
        job_postings_fact
    WHERE
        salary_year_avg IS NOT NULL
    GROUP BY
        company_id
),
flat_salary_table AS (
    SELECT
        company_id,
        average_salary,
        UNNEST(salary_list) AS flat_salary
    FROM
        company_salary
)
SELECT
    company_id,
    flat_salary,
    average_salary
FROM
    flat_salary_table
WHERE
    flat_salary > 1.5 * average_salary;
