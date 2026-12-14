execute unless loaded 0 0 0 run return run schedule function fossil_frights:animations/front_door/load 1t
execute unless loaded -16 0 0 run return run schedule function fossil_frights:animations/front_door/load 1t

kill @e[type=minecraft:item_display,tag=ff_front_door]
summon minecraft:item_display 2.999 80.0 9.0 {Tags:["ff_front_door","ff_front_door.left"],Rotation:[90,0],teleport_duration:2,item:{id:"minecraft:stone",components:{"minecraft:item_model":"fossil_frights:display/general/front_door/left"}},transformation:{right_rotation:{axis:[0,1,0],angle:1.57079632679},scale:[2,2,2],left_rotation:[0,0,0,1],translation:[0,3,0]}}
summon minecraft:item_display -1.999 80.0 9.0 {Tags:["ff_front_door","ff_front_door.right"],Rotation:[-90,0],teleport_duration:2,item:{id:"minecraft:stone",components:{"minecraft:item_model":"fossil_frights:display/general/front_door/right"}},transformation:{right_rotation:{axis:[0,1,0],angle:-1.57079632679},scale:[2,2,2],left_rotation:[0,0,0,1],translation:[0,3,0]}}
execute as @e[limit=2,type=minecraft:item_display,tag=ff_front_door] run data modify entity @s teleport_duration set compute default integer {type:"minecraft:from_float",input:{type:"minecraft:mul",inputs:[90,{type:"minecraft:div",left:"fossil_frights:front_door/animation_seconds",right:"fossil_frights:front_door/open_angle"}]}}

execute store result score #front_door.max_step ff_global run compute default integer {type:"minecraft:max",inputs:[1,{type:"minecraft:from_float",input:{type:"minecraft:mul",inputs:[20,"fossil_frights:front_door/animation_seconds"]}}]}

scoreboard players set #front_door.state ff_global 0
scoreboard players set #front_door.step ff_global 0
scoreboard players set #front_door.delay ff_global 0
function fossil_frights:animations/front_door/effects/clear_fully_open_collision
function fossil_frights:animations/front_door/effects/place_light_occluding_blocks

function fossil_frights:animations/front_door/open
