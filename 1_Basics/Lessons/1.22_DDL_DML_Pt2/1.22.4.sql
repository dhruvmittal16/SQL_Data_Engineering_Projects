CREATE VIEW cloud_engineering_roles_view AS
SELECT
    jpf.job_title,
    cd.name AS company_name,
    sd.skills
FROM
    data_jobs.job_postings_fact AS jpf
    INNER JOIN data_jobs.company_dim AS cd
        ON jpf.company_id = cd.company_id
    INNER JOIN data_jobs.skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id
    INNER JOIN data_jobs.skills_dim AS sd
        ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND (sd.skills = 'aws' OR sd.skills = 'gcp');


SELECT *
FROM cloud_engineering_roles_view
LIMIT 10;

SELECT COUNT(*)
FROM cloud_engineering_roles_view;