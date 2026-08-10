
SELECT 
    *
FROM 
    {{ source('Source', 'weathertable') }}