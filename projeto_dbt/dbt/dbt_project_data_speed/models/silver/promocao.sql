select specialofferid,
description,
type,
category,
discountpct
from {{source("fonte_bronze", "promocao")}}