SELECT *
FROM
    information_schema.tables
WHERE
    table_catalog = 'data_jobs'
    AND table_name = 'job_postings_fact';