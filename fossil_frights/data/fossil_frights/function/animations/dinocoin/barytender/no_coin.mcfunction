scoreboard players set @s ff_barytender_streak 0
scoreboard players set @s ff_barytender_last_clicked 0
execute unless score @s ff_bary_chat_until > #gametime ff_global run function fossil_frights:animations/dinocoin/barytender/message/no_coin
function fossil_frights:player/actionbar/show/generic/requires_dinocoins.1
