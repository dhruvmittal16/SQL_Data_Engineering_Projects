USE company_jobs;

UPDATE dev.application_fact
SET date_applied = '2025-12-09'
WHERE application_id = 1;

UPDATE dev.application_fact
SET date_applied = '2025-12-20'
WHERE application_id = 2;

UPDATE dev.application_fact
SET date_applied = '2025-12-10'
WHERE application_id = 3;

UPDATE dev.application_fact
SET date_applied = '2025-12-08'
WHERE application_id = 4;

SELECT * 
FROM dev.application_fact;