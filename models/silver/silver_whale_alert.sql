WITH WALE AS (
    SELECT
        output_address,
        SUM(output_value) AS total_output_value,
        COUNT(*) AS total_transactions
    FROM {{ ref('bronze_btc') }}
    GROUP BY output_address
)

SELECT
    w.output_address,
    w.total_output_value,
    w.total_transactions,
    {{ convert_to_usd('w.total_output_value') }} AS total_output_value_usd
FROM WALE w