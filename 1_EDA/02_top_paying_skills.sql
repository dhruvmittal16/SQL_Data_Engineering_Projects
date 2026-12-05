/*

Question: What are the highest paying skills for Data Engineers in India?
- Calculate the median salary for each skill required in data engineering positions.
- Focus on remote positions with specified salaries.
- Include skill frequency to identify both salary and demand.
Why?
    - Helps identify which skills command the highest compensation while also 
    showing how common those skills are, providing a more complete picture 
    for skill development priorities.
    - The median is used instead of the average to reduce the impact of the 
    outlier salaries

*/

SELECT 
    sd.skills AS Skill,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) as Median_Salary,
    COUNT(jpf.*) AS Skill_Frequency
FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim AS sd
        ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_country = 'India'
    AND jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY
    sd.skills
HAVING COUNT(jpf.job_id) >= 100
ORDER BY
    Median_Salary DESC
LIMIT 25;

/*

Key Insights:
- Databricks leads the pack with $169k median salary with medium demand (764 job postings)
- Github, PySpark and Snowflake have high paying median salaries as well with decend demand (Github: 155 postings, PySpark:590 postings, Snowflake: 857 postings)
- The most sought-after skills are SQL and Python with median salaries of $54K which is on the lower side of the entire spectrum.
┌────────────┬───────────────┬─────────────────┐
│   Skill    │ Median_Salary │ Skill_Frequency │
│  varchar   │    double     │      int64      │
├────────────┼───────────────┼─────────────────┤
│ databricks │      169500.0 │             764 │
│ github     │      156000.0 │             155 │
│ pyspark    │      134750.0 │             590 │
│ snowflake  │      111000.0 │             857 │
│ bigquery   │       97050.0 │             323 │
│ pandas     │       82000.0 │             149 │
│ airflow    │       80000.0 │             706 │
│ aws        │       80000.0 │            1503 │
│ redshift   │       80000.0 │             480 │
│ terraform  │       80000.0 │             174 │
│ gcp        │       61200.0 │             589 │
│ spark      │       61200.0 │            1273 │
│ cassandra  │       61200.0 │             160 │
│ scala      │       61200.0 │             650 │
│ java       │       57600.0 │             691 │
│ git        │       57600.0 │             400 │
│ jira       │       57600.0 │             188 │
│ hadoop     │       57600.0 │             721 │
│ kubernetes │       55000.0 │             277 │
│ azure      │       54000.0 │            1384 │
│ kafka      │       54000.0 │             570 │
│ sql        │       54000.0 │            2515 │
│ oracle     │       54000.0 │             273 │
│ dynamodb   │       54000.0 │             116 │
│ python     │       54000.0 │            2278 │
└────────────┴───────────────┴─────────────────┘
  25 rows                            3 columns

/*