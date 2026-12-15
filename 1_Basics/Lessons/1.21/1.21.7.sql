USE company_jobs;

ALTER TABLE dev.application_fact
ALTER COLUMN follow_up_timestamp TYPE DATE;

DESCRIBE dev.application_fact;