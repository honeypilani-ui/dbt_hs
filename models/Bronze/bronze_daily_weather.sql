WITH daily_weather as (
    SELECT 
        *
    FROM {{ ref('source_weather') }}
)

SELECT * FROM daily_weather