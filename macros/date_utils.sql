{% macro function1(x) %}
CASE WHEN to_timestamp({{x}}) < CURRENT_DATE THEN 'PAST'
ELSE 'FUTURE' END as time_check
{% endmacro %}


-- Get Season Macro

{% macro get_season(x) %}

CASE 
    WHEN MONTH(to_timestamp({{x}})) IN (12,1,2) THEN 'WINTER'
    WHEN MONTH(to_timestamp({{x}})) IN (3,4,5) THEN 'SPRING'
    WHEN MONTH(to_timestamp({{x}})) IN (6,7,8) THEN 'SUMMER'
    ELSE 'AUTUM'
    END AS STATION_OF_YEAR

{% endmacro %}
