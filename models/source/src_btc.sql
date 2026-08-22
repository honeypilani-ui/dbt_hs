{{
    config(
        materialized = 'incremental',
        incremental_strategy = 'merge',
        unique_key = 'HASH_KEY'

    )
}}


SELECT
*
FROM {{ source('source', 'BTC') }}

{% if is_incremental() %}

WHERE BLOCK_TIMESTAMP > (SELECT MAX(BLOCK_TIMESTAMP) FROM {{ this }})

{% endif %}