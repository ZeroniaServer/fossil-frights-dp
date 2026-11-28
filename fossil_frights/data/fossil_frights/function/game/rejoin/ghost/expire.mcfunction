function fossil_frights:messages/rejoin/expired
execute if entity @s[tag=ff_rejoin_frights] run function fossil_frights:game/reset
execute if entity @s[tag=ff_rejoin_heists_guard] run scoreboard players remove $heist_guard_count ff_heist 1
execute if entity @s[tag=ff_rejoin_heists_thief] run scoreboard players remove $heist_guard_count ff_heist 1
execute unless entity @s[tag=ff_rejoin_frights] run function fossil_frights:game/rejoin/cleanup/marker