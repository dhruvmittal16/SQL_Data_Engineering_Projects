/* 

Question: What are the most in-demand skills for data engineers in Indian Market?
    1) Identify the top 10 in-demand skills for data engineers.
    2) Focus on Remote Job Postings.
    3) Why?
        Retrieves the top 10 skills with the highest demand in the remote
        job market, providing insights into the most valuable skills for
        data engineers seeking remote work.
*/


SELECT 
    sd.skills AS Skills,
    COUNT(jpf.*) AS Skill_Demand_Count
FROM
    job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sjd 
        ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim AS sd
        ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = TRUE
    AND jpf.job_country = 'India'
GROUP BY
    sd.skills
ORDER BY 
    Skill_Demand_Count DESC
LIMIT 10;

/*

Key Takeaways:

This result is applicable for Data Engineering jobs in India with an option for remote work.

- SQL and Python are the most sought-after skills for Data Engineers.
- Cloud platforms like AWS and Azure are critical as well for Data Engineering activities (to build pipelines etc effectively)
- Big data tools like Spark are highly valued as well.
- Data Pipeline tools like Snowflake, Databricks, Hadoop and Airflow are also strong in demand. 

┌────────────┬────────────────────┐
│   Skills   │ Skill_Demand_Count │
│  varchar   │       int64        │
├────────────┼────────────────────┤
│ sql        │               2515 │
│ python     │               2278 │
│ aws        │               1503 │
│ azure      │               1384 │
│ spark      │               1273 │
│ snowflake  │                857 │
│ databricks │                764 │
│ hadoop     │                721 │
│ airflow    │                706 │
│ java       │                691 │
└────────────┴────────────────────┘
  10 rows               2 columns

*/