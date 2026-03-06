
WITH dim_cliente AS(
    SELECT 
    sk_cliente,
    nk_cliente
    FROM {{ref("dim_cliente")}}

), dim_motivo_venda AS (
    SELECT 
    sk_motivo_venda,
    nk_motivo_venda,
    nk_venda
    FROM {{ref("dim_motivo_venda")}}

), dim_cartao_credito AS (
    SELECT 
    sk_cartao_credito,
    nk_cartao_credito
    FROM {{ref("dim_cartao_credito")}}

), dim_territorio AS (
    SELECT sk_territorio,
    nk_territorio
    FROM {{ref("dim_territorio")}}

), dim_moeda AS (
    SELECT sk_moeda,
    nk_moeda
    FROM {{ref("dim_moeda")}}

), dim_promocao AS (
    SELECT sk_promocao,
    nk_promocao
    FROM {{ref("dim_promocao")}}

), dim_tempo AS (
    SELECT sk_tempo,
    data_referencia
    FROM {{ref("dim_tempo")}}

)

SELECT 
{{ dbt_utils.generate_surrogate_key(['venda.salesorderdetailid','dim_motivo_venda.sk_motivo_venda']) }} AS sk_venda,
venda.salesorderid AS nk_venda,
venda.salesorderdetailid AS nk_detalhe_venda,
COALESCE(dim_cliente.sk_cliente, '{{var("fk_null")}}') AS sk_cliente,
COALESCE(dim_motivo_venda.sk_motivo_venda, '{{var("fk_null")}}') AS sk_motivo_venda,
dim_cartao_credito.sk_cartao_credito AS sk_cartao_credito,
dim_territorio.sk_territorio AS sk_territorio,
dim_moeda.sk_moeda AS sk_moeda,
dim_promocao.sk_promocao AS sk_promocao,
venda.productid AS nk_produto,
venda.unitprice AS preco_unitario_produto,
venda.unitpricediscount AS preco_desconto_produto,
venda.orderqty AS qtd_produto,
venda.subtotal AS subtotal,
venda.taxamt AS taxa,
venda.freight AS frete,
venda.totaldue AS valor_total,
dt_pedido.sk_tempo AS sk_data_pedido,
dt_envio.sk_tempo AS sk_data_envio,
dt_entrega.sk_tempo AS sk_data_entrega
FROM {{ref("venda")}} venda
LEFT JOIN dim_promocao ON dim_promocao.nk_promocao = venda.specialofferid
LEFT JOIN dim_moeda ON dim_moeda.nk_moeda = venda.currencyrateid
LEFT JOIN dim_territorio ON dim_territorio.nk_territorio = venda.territoryid
LEFT JOIN dim_cartao_credito ON dim_cartao_credito.nk_cartao_credito = venda.creditcardid
LEFT JOIN dim_motivo_venda ON dim_motivo_venda.nk_venda = venda.salesorderid
LEFT JOIN dim_cliente ON dim_cliente.nk_cliente = venda.customerid
LEFT JOIN dim_tempo dt_pedido ON dt_pedido.data_referencia = venda.orderdate
LEFT JOIN dim_tempo dt_entrega ON dt_entrega.data_referencia = venda.duedate
LEFT JOIN dim_tempo dt_envio ON dt_envio.data_referencia = venda.shipdate