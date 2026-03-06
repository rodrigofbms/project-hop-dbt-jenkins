select mtc.currencyrateid,
mtc.fromcurrencycode,
mtc.tocurrencycode,
mtc.averagerate
from {{source("fonte_bronze", "moeda_taxa_cambio")}} mtc