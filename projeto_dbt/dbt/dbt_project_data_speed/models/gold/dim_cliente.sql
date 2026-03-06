WITH cliente AS (
    Select customerid,
    name_store,
    name_territory
    from {{ref("cliente")}}
)

Select 
{{dbt_utils.generate_surrogate_key(['customerid'])}} as sk_cliente, 
customerid as nk_cliente,
name_store as nome_loja,
name_territory as nome_territorio,
current_date as data_carga
from cliente