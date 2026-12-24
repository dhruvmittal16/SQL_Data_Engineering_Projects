WITH salary_trend AS (
    SELECT
        job_title_short,
        salary_year_avg,
        job_posted_date,
        LEAD(salary_year_avg) OVER(
            PARTITION BY job_title_short
            ORDER BY job_posted_date
        ) AS next_salary
    FROM
        job_postings_fact
    WHERE
        salary_year_avg IS NOT NULL
)
SELECT
    job_title_short,
    job_posted_date,
    salary_year_avg,
    next_salary,
    CASE
        WHEN salary_year_avg > next_salary THEN 'Decreasing'
        WHEN salary_year_avg < next_salary THEN 'Increasing'
        WHEN salary_year_avg = next_salary THEN 'Stable'
    END AS trend_direction
FROM
    salary_trend
ORDER BY
    job_title_short,
    job_posted_date
LIMIT 1000;