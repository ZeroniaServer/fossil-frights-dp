advancement revoke @s only fossil_frights:interactions/meganog
execute unless predicate fossil_frights:game_state/game_running run return 0
execute unless predicate fossil_frights:player/is_playing run return 0
execute if predicate fossil_frights:game_state/heist_mode_active if predicate fossil_frights:player/team/guard if items entity @s fossil_frights:player/all *[minecraft:custom_data~{itemID:"dinonog"}] run return run function fossil_frights:key/lock/dinonog_denied
execute if score $meganog_cooldown ff_meganog matches 1.. run return run function fossil_frights:game/meganog/unavailable
execute if predicate fossil_frights:game_state/heist_mode_active in minecraft:overworld positioned 9.5 70.0 49.5 run function fossil_frights:game/meganog/evil_state
execute if predicate fossil_frights:player/team/thief unless score $meganog_evil ff_meganog matches 1 run return run function fossil_frights:game/meganog/guard_nearby
execute if predicate fossil_frights:player/team/thief store result score $meganog_given ff_meganog run loot give @s loot fossil_frights:items/heists/evilnog
execute unless predicate fossil_frights:player/team/thief store result score $meganog_given ff_meganog run loot give @s loot fossil_frights:items/storage/dinonog
execute unless score $meganog_given ff_meganog matches 1.. run return run function fossil_frights:player/actionbar/show/generic/barytender_inventory_full
scoreboard players operation $meganog_total ff_meganog = #meganog_cooldown_seconds ff_meganog
execute unless score $meganog_total ff_meganog matches 9.. run scoreboard players set $meganog_total ff_meganog 9
scoreboard players operation $meganog_cooldown ff_meganog = $meganog_total ff_meganog
scoreboard players set $meganog_frame ff_meganog 0
scoreboard players set $meganog_frame_last ff_meganog 0
scoreboard players set $meganog_drain ff_meganog 0
schedule function fossil_frights:game/meganog/drain 1t replace
execute in minecraft:overworld as @e[type=minecraft:interaction,tag=ff_meganog,limit=1] at @s run playsound minecraft:item.honey_bottle.drink block @a[distance=..8] ~ ~ ~ 1 1
execute if score $meganog_evil ff_meganog matches 0 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {score:{name:"$meganog_cooldown",objective:"ff_meganog"},color:"#f6e1b1"}
execute if score $meganog_evil ff_meganog matches 1 run data modify entity @e[type=minecraft:text_display,tag=ff_meganog,limit=1] text set value {score:{name:"$meganog_cooldown",objective:"ff_meganog"},color:"#ff8081"}
schedule function fossil_frights:game/meganog/cooldown 1s replace
