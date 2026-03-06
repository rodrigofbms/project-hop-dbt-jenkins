select creditcardid,
cardtype,
cardnumber,
expmonth,
expyear
from {{source("fonte_bronze", "cartao_credito")}}