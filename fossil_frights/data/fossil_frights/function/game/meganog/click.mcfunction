advancement revoke @s only fossil_frights:interactions/meganog
execute unless predicate fossil_frights:game_state/game_running run return 0
execute unless predicate fossil_frights:player/is_playing run return 0
execute if score $meganog_cooldown ff_heist matches 1.. run return run function fossil_frights:game/meganog/unavailable
execute store result score $meganog_given ff_heist run loot give @s loot fossil_frights:items/storage/dinonog
execute unless score $meganog_given ff_heist matches 1.. run return run function fossil_frights:player/actionbar/show/generic/barytender_inventory_full
execute if predicate fossil_frights:player/team/guard run tag @s add ff_has_dinonog
scoreboard players set $meganog_cooldown ff_heist 30
scoreboard players set $meganog_drain ff_heist 0
schedule function fossil_frights:game/meganog/drain 1t replace
execute in minecraft:overworld as @e[type=minecraft:interaction,tag=ff_meganog,limit=1] at @s run playsound minecraft:item.honey_bottle.drink block @a[distance=..8] ~ ~ ~ 1 1
data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {text:"30"}
schedule function fossil_frights:game/meganog/cooldown 1s replace
