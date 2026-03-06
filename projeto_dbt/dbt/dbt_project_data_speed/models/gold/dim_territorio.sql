WITH territorio AS (
    SELECT 
    territoryid,
    "name",
    countryregioncode,
    "group"
    FROM {{ref("territorio")}}
)

SELECT
{{dbt_utils.generate_surrogate_key(['territoryid'])}} as sk_territorio,
territoryid as nk_territorio,
"name" as nome_territorio,
countryregioncode as codigo_pais,
"group" as grupo,
current_date as data_carga
from territorio