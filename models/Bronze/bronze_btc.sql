{{
    config(
        materialized = 'incremental',
        incremental_strategy = 'append'
    )
}}

WITH FLATTERN AS (
select 
tx.hash_key,
tx.block_number,
tx.block_timestamp,
tx.is_coinbase,
f.value:address::STRING as output_address,
f.value:value::FLOAT as output_value
from
{{ ref('src_btc') }} tx,

LATERAL FLATTEN(input => OUTPUTS) f
WHERE f.value:address IS NOT NULL

{% if is_incremental() %}

AND tx.block_timestamp >= (select max(block_timestamp) from {{ this}})

{% endif %}
)

SELECT * FROM FLATTERN