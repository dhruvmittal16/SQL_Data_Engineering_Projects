USE company_jobs;

ALTER TABLE dev.application_fact
RENAME COLUMN follow_up_timestamp TO follow_up_date;

SELECT *
FROM dev.application_fact;