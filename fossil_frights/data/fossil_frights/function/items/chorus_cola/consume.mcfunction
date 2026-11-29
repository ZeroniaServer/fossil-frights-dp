advancement revoke @s only fossil_frights:items/chorus_cola_drink/consume

# Disappear effects
execute at @s run particle minecraft:portal ~ ~1 ~ 0 0.5 0 0.5 50
tag @s add chorus_cola.player
execute at @s run playsound minecraft:entity.player.teleport master @a[tag=!chorus_cola.player] ~ ~ ~
tag @s remove chorus_cola.player

# Teleport
execute if predicate fossil_frights:game_state/heist_mode_active at @s run tag @e[type=minecraft:sulfur_cube,tag=ff_heist_ice_sculpture_driver,distance=..3] add ff_chorus_cola.sculpture
execute unless predicate fossil_frights:game_state/heist_mode_active at @s run tag @e[type=minecraft:sulfur_cube,tag=ff_ice_sculpture_driver,distance=..3] add ff_chorus_cola.sculpture
scoreboard players set #position_at_nearest_thief ff_dummy 0
execute if predicate fossil_frights:game_state/heist_mode_active if entity @s[predicate=fossil_frights:player/team/guard] run scoreboard players set #position_at_nearest_thief ff_dummy 1
execute if score #position_at_nearest_thief ff_dummy matches 0 run function fossil_frights:items/chorus_cola/teleport/main
execute if score #position_at_nearest_thief ff_dummy matches 1 positioned as @n[type=player,predicate=fossil_frights:player/team/thief,gamemode=adventure] run function fossil_frights:items/chorus_cola/teleport/main

execute if entity @s[tag=ff_chorus_cola.teleported] as @e[type=minecraft:sulfur_cube,tag=ff_chorus_cola.sculpture] at @s run particle minecraft:portal ~ ~1 ~ 0 0.5 0 0.5 50
execute if entity @s[tag=ff_chorus_cola.teleported] at @s run tp @e[type=minecraft:sulfur_cube,tag=ff_chorus_cola.sculpture] ~ ~ ~
execute if entity @s[tag=ff_chorus_cola.teleported] as @e[type=minecraft:sulfur_cube,tag=ff_chorus_cola.sculpture] at @s run particle minecraft:reverse_portal ~ ~1 ~ 0 0.5 0 0.5 50
tag @e[type=minecraft:sulfur_cube,tag=ff_chorus_cola.sculpture] remove ff_chorus_cola.sculpture
tag @s remove ff_chorus_cola.teleported

# Appear effects
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0 0.5 0 0.5 50
tag @s add chorus_cola.player
execute at @s run playsound minecraft:entity.player.teleport master @a[tag=!chorus_cola.player] ~ ~ ~
tag @s remove chorus_cola.player
execute at @s run playsound minecraft:entity.player.teleport master @s ~ ~ ~ 1 1 1

execute unless predicate fossil_frights:entity/effects/blindness run effect give @s minecraft:blindness 1 0 true

execute positioned as @e[limit=1,sort=random] facing entity @e[limit=1,sort=random,distance=0.001..] feet run rotate @s ~ 0
