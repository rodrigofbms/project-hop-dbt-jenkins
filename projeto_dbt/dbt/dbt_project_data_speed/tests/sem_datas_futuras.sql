SELECT *
FROM {{ ref('venda') }}
WHERE orderdate > shipdate