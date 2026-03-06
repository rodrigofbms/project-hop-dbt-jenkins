{{
    config(
        unique_key=['salesorderid', 'salesreasonid']
    )
}}

select mv.salesreasonid,
pm.salesorderid,
mv."name",
mv.reasontype
from {{source("fonte_bronze", "motivo_venda")}} mv
inner join {{source("fonte_bronze", "pedido_venda_motivo_venda")}} pm on mv.salesreasonid  = pm.salesreasonid