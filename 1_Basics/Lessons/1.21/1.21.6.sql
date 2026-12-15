USE company_jobs;

ALTER TABLE dev.application_fact
ADD COLUMN follow_up_timestamp TIMESTAMPTZ;

SELECT *
FROM dev.application_fact;