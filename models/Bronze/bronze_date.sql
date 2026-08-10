select 
to_timestamp(time) as TimeStamp,
Date(to_timestamp(time)) as Date,
dayname(to_timestamp(time)) as Day,
month(to_timestamp(time)) as month,
CASE 
    WHEN dayname(to_timestamp(time)) IN ('Sat','Sun')
         THEN 'WEEKEND' 
    ELSE 'BUSINESSDAY'
    END AS DAY_TYPE,

{{ get_season('time') }} 
,

{{ function1('time') }} 

from {{ ref('source_weather') }}