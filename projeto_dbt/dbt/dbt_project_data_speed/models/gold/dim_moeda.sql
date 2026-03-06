WITH moeda AS (
    SELECT 
    currencyrateid,
    fromcurrencycode,
    tocurrencycode,
    averagerate
    FROM {{ref("moeda")}}

)

SELECT
{{dbt_utils.generate_surrogate_key(['currencyrateid'])}} as sk_moeda,
currencyrateid as nk_moeda,
fromcurrencycode as moeda_origem,
tocurrencycode as moeda_destino,
averagerate as valor_conversao,
current_date as data_carga
FROM moeda