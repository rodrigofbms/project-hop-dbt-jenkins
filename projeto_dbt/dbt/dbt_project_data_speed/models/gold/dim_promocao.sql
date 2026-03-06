WITH promocao AS (
    SELECT 
    specialofferid,
    description,
    type,
    category,
    discountpct
    FROM {{ref("promocao")}}
)

SELECT 
{{dbt_utils.generate_surrogate_key(['specialofferid'])}} as sk_promocao,
specialofferid as nk_promocao,
description as descricao,
type as tipo,
category as categoria,
discountpct as valor_desconto,
current_date as data_carga
FROM promocao