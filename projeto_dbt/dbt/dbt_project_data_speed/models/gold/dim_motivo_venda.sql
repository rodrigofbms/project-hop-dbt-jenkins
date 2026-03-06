WITH motivo_venda AS (
    SELECT 
    salesreasonid,
    salesorderid,
    "name",
    reasontype
    FROM {{ref("motivo_venda")}}
    )

Select 
{{dbt_utils.generate_surrogate_key(['salesreasonid', 'salesorderid'])}} as sk_motivo_venda,
salesreasonid as nk_motivo_venda,
salesorderid as nk_venda,
"name" as nome_motivo,
reasontype as tipo_motivo,
current_date as data_carga
from motivo_venda

