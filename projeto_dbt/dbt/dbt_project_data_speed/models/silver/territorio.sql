SELECT territoryid,
rowguid,
countryregioncode,
"name",
"group",
salesytd,
saleslastyear,
costytd,
costlastyear,
modifieddate
FROM {{source("fonte_bronze", "territorio_venda")}}