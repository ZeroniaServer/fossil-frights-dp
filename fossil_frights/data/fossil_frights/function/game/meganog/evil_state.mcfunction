scoreboard players set $meganog_next ff_heist 0
execute if entity @a[predicate=fossil_frights:player/team/thief,gamemode=!spectator,distance=..5,limit=1] unless entity @a[predicate=fossil_frights:player/team/guard,gamemode=!spectator,distance=..6,limit=1] run scoreboard players set $meganog_next ff_heist 1
execute if score $meganog_next ff_heist matches 1 unless score $meganog_evil ff_heist matches 1 run function fossil_frights:game/meganog/evil_enable
execute if score $meganog_next ff_heist matches 0 if score $meganog_evil ff_heist matches 1 run function fossil_frights:game/meganog/evil_disable
