-- Usando o jinja para definir o tipo de incremento de dados e as chaves únicas para controlar 
-- e ao final define commo deve ser feito o incremento dos dados
{{
    config(
        materialized='incremental',
        unique_key=['salesorderid', 'salesorderdetailid']
    )
}}

select
dv.salesorderid,
dv.salesorderdetailid,
cv.customerid,
cv.territoryid,
COALESCE(cv.creditcardid, -1) as creditcardid,
cv.shipmethodid,
COALESCE(cv.currencyrateid, -1) as currencyrateid,
dv.orderqty,
dv.productid,
dv.specialofferid,
dv.unitprice::NUMERIC(10,2),
dv.unitpricediscount::NUMERIC(10,2),
dv.rowguid,
dv.modifieddate::DATE,
cv.orderdate::DATE,
cv.shipdate::DATE,
cv.duedate::DATE,
cv.subtotal::NUMERIC(10,2),
cv.status,
cv.taxamt::NUMERIC(10,2),
cv.freight::NUMERIC(10,2),
cv.totaldue::NUMERIC(10,2)
from {{source("fonte_bronze", "detalhe_venda")}} dv -- Referenciado do silver.yml
inner join {{source("fonte_bronze", "cabecalho_venda")}} cv -- Referenciado do silver.yml
on dv.salesorderid = cv.salesorderid

-- Definindo o incremento dos dados
{% if is_incremental() %}
    where cv.orderdate > (select MAX(orderdate) from {{this}})
{% endif %}

-- Para usar a carga full, caso seja necessário para adicionar alguma informação, é so utilizar o comando no terminal '--full-refresh'