WITH cartao_credito AS (
    SELECT 
    creditcardid,
    cardtype
    from {{ref("cartao_credito")}}
)

SELECT 
{{ dbt_utils.generate_surrogate_key(['creditcardid']) }} AS sk_cartao_credito,
creditcardid as nk_cartao_credito,
cardtype as tipo_cartao,
current_date as data_carga
FROM cartao_credito