WITH salary_expenditure AS (
    SELECT
        company_id,
        job_id,
        salary_year_avg,
        SUM(salary_year_avg) OVER(
            PARTITION BY company_id
        ) AS company_salary_expenditure
    FROM
        job_postings_fact
    WHERE
        salary_year_avg IS NOT NULL
)
SELECT
    company_id,
    job_id,
    salary_year_avg,
    company_salary_expenditure,
    (salary_year_avg/company_salary_expenditure) * 100 AS percent_of_total_spend
FROM
    salary_expenditure
ORDER BY
    company_id
LIMIT 1000;