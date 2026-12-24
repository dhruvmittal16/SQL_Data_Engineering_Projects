SELECT 
    name,
    LOWER(TRIM(name)) AS normalised_name
FROM    
    company_dim
LIMIT 20;