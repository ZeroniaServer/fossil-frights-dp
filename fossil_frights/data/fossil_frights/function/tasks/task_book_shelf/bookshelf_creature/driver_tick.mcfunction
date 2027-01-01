execute if predicate fossil_frights:entity/is_on_fire run data modify entity @s Fire set value 0

scoreboard players set #cancel_bookshelf_creature_advancement_trigger ff_global 1
execute unless predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:targeted_entity":{}}} at @s run damage @s 0.1 minecraft:player_attack by @e[limit=1,sort=nearest,type=minecraft:player,gamemode=!spectator,tag=!ff_bookshelf_acknowledged,predicate=fossil_frights:player/is_playing]
scoreboard players reset #cancel_bookshelf_creature_advancement_trigger ff_global

execute if entity @e[limit=1,distance=..1.5,type=minecraft:player,tag=!spectator,tag=!ff_bookshelf_acknowledged] run attribute @s minecraft:movement_speed modifier add fossil_frights:bookshelf_creature_paused -1 add_multiplied_total
execute unless entity @e[limit=1,distance=..1.5,type=minecraft:player,tag=!spectator,tag=!ff_bookshelf_acknowledged] run attribute @s minecraft:movement_speed modifier remove fossil_frights:bookshelf_creature_paused

scoreboard players set #target_is_nearby ff_dummy 0
execute store success score #target_is_nearby ff_dummy on target if entity @s[distance=..24]
execute if score #target_is_nearby ff_dummy matches 0 as @e[limit=1,distance=..0.001,type=minecraft:strider,tag=ff_bookshelf_creature.body] run data modify entity @s Glowing set value true
execute if score #target_is_nearby ff_dummy matches 0 as @e[limit=1,distance=..0.001,type=minecraft:strider,tag=ff_bookshelf_creature.body] on passengers if entity @s[type=minecraft:item_display,tag=ff_bookshelf_creature.head] run data modify entity @s Glowing set value true
execute if score #target_is_nearby ff_dummy matches 1 as @e[limit=1,distance=..0.001,type=minecraft:strider,tag=ff_bookshelf_creature.body] run data modify entity @s Glowing set value false
execute if score #target_is_nearby ff_dummy matches 1 as @e[limit=1,distance=..0.001,type=minecraft:strider,tag=ff_bookshelf_creature.body] on passengers if entity @s[type=minecraft:item_display,tag=ff_bookshelf_creature.head] run data modify entity @s Glowing set value false

scoreboard players set #target_is_nearby ff_dummy 0
execute store success score #target_is_nearby ff_dummy on target if entity @s[distance=..36]
execute if score #target_is_nearby ff_dummy matches 0 if predicate {type:"minecraft:int_value_check",value:"fossil_frights:gametime",test:{min:{type:"minecraft:add",inputs:[{type:"minecraft:score",target:{type:"minecraft:fixed",name:"#bookshelf_creature_start_timestamp"},score:"ff_global"},40]}}} at @e[limit=1,sort=nearest,type=minecraft:player,gamemode=!spectator,gamemode=!creative,tag=!ff_bookshelf_acknowledged,predicate=fossil_frights:player/is_playing] run tp @s ^ ^ ^-1.5 ~ 0
