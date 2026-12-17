USE company_jobs;

UPDATE dev.application_fact
SET internal_candidate = TRUE
WHERE application_id IN (1,3);

SELECT *
FROM dev.application_fact;