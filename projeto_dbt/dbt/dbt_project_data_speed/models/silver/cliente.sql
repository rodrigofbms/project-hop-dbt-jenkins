select c.customerid,
l."name" as name_store,
tv."name" as name_territory,
tv."group"
from {{source("fonte_bronze", "cliente")}} c
inner join {{source("fonte_bronze", "territorio_venda")}} tv on c.territoryid = tv.territoryid
inner join {{source("fonte_bronze", "loja")}} l on c.storeid = l.businessentityid