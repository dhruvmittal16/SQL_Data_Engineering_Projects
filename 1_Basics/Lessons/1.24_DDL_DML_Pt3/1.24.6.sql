-- DELETE FROM staging.priority_skills 
-- WHERE skill_id = 183;

-- SELECT * FROM staging.priority_skills;

MERGE INTO main.job_skill_priorities AS tgt
USING staging.priority_skills AS src
ON tgt.skill_id = src.skill_id

WHEN NOT MATCHED BY SOURCE THEN
UPDATE SET
    status = 'INACTIVE';

SELECT * FROM main.job_skill_priorities;