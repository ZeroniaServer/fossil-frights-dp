scoreboard players reset #bookshelf_creature_active ff_global
scoreboard players reset #bookshelf_creature_start_timestamp ff_global
scoreboard players reset #bookshelf_creature_spoke ff_global

kill @e[type=minecraft:interaction,tag=ff_bookshelf_creature]
kill @e[type=minecraft:area_effect_cloud,tag=ff_bookshelf_creature]
kill @e[type=minecraft:item_display,tag=ff_bookshelf_creature]
execute as @e[type=minecraft:vindicator,tag=ff_bookshelf_creature] run function fossil_frights:entity/kill_discretely
execute as @e[type=minecraft:strider,tag=ff_bookshelf_creature] run function fossil_frights:entity/kill_discretely

setblock 18 71 29 minecraft:chiseled_bookshelf[facing=north]{} strict
execute positioned 18.0 71.0 29.0 as @e[dx=0,dy=0,dz=0,type=minecraft:player,gamemode=!spectator] positioned as @s run tp @s ~ 72.0 ~
data modify entity @e[limit=1,type=minecraft:item_display,tag=ff_task_book_shelf_display,tag=!ff_bookshelf_creature] view_range set value 1
kill @e[type=minecraft:interaction,tag=ff_task_book_shelf_slot]
summon minecraft:interaction 18.833 71.5 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_0"],width:0.333,height:0.499,response:false}
summon minecraft:interaction 18.5 71.5 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_1"],width:0.333,height:0.499,response:false}
summon minecraft:interaction 18.167 71.5 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_2"],width:0.333,height:0.499,response:false}
summon minecraft:interaction 18.833 71.0 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_3"],width:0.333,height:0.5,response:false}
summon minecraft:interaction 18.5 71.0 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_4"],width:0.333,height:0.5,response:false}
summon minecraft:interaction 18.167 71.0 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_5"],width:0.333,height:0.5,response:false}
