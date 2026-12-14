execute unless loaded 0 0 0 run return run schedule function fossil_frights:animations/front_door/load 1t
execute unless loaded -16 0 0 run return run schedule function fossil_frights:animations/front_door/load 1t

kill @e[type=minecraft:item_display,tag=ff_front_door]
summon minecraft:item_display 2.999 80.0 9.0 {Tags:["ff_front_door","ff_front_door.left"],Rotation:[90,0],teleport_duration:2,item:{id:"minecraft:stone",components:{"minecraft:item_model":"fossil_frights:display/general/front_door/left"}},transformation:{right_rotation:{axis:[0,1,0],angle:1.57079632679},scale:[2,2,2],left_rotation:[0,0,0,1],translation:[0,3,0]}}
summon minecraft:item_display -1.999 80.0 9.0 {Tags:["ff_front_door","ff_front_door.right"],Rotation:[-90,0],teleport_duration:2,item:{id:"minecraft:stone",components:{"minecraft:item_model":"fossil_frights:display/general/front_door/right"}},transformation:{right_rotation:{axis:[0,1,0],angle:-1.57079632679},scale:[2,2,2],left_rotation:[0,0,0,1],translation:[0,3,0]}}

scoreboard players set #front_door.state ff_global 0
scoreboard players set #front_door.step ff_global 0
scoreboard players set #front_door.delay ff_global 0
function fossil_frights:animations/front_door/effects/clear_fully_open_collision
function fossil_frights:animations/front_door/effects/place_light_occluding_blocks

function fossil_frights:animations/front_door/open
