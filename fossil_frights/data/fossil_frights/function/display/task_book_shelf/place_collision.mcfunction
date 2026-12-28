setblock 18 71 29 minecraft:chiseled_bookshelf[facing=north]{} strict
particle minecraft:cloud 18.5 71.5 29.1 0.4 0.4 0.4 0.01 10

kill @e[type=minecraft:interaction,tag=ff_task_book_shelf_slot]
summon minecraft:interaction 18.833 71.5 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_0"],width:0.333,height:0.499,response:false}
summon minecraft:interaction 18.5 71.5 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_1"],width:0.333,height:0.499,response:false}
summon minecraft:interaction 18.167 71.5 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_2"],width:0.333,height:0.499,response:false}
summon minecraft:interaction 18.833 71.0 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_3"],width:0.333,height:0.5,response:false}
summon minecraft:interaction 18.5 71.0 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_4"],width:0.333,height:0.5,response:false}
summon minecraft:interaction 18.167 71.0 29.166 {Tags:["ff_task_book_shelf_slot","ff_task_book_shelf_slot_5"],width:0.333,height:0.5,response:false}
kill @e[type=minecraft:item_display,tag=ff_day_1_book_marker]
summon minecraft:item_display 18.5 71.0 29.5 {Tags:["ff_day_1_book_marker"],view_range:0,glow_color_override:5635925,item:{id:"minecraft:stone",components:{"minecraft:item_model":"fossil_frights:display/misc/transparent_cube"}},transformation:{right_rotation:[0,0,0,1],scale:[1,1,1],left_rotation:[0,0,0,1],translation:[0,0.5,0]},width:1,height:1}
kill @e[type=minecraft:text_display,tag=ff_day_1_book_marker]
summon minecraft:text_display 18.5 72.1 28.97 {Tags:["ff_day_1_book_marker"],view_range:0,text:{text:"!",bold:true},Rotation:[180,0],background:0,brightness:{sky:15,block:15},transformation:{right_rotation:[0,0,0,1],scale:[2,2,2],left_rotation:[0,0,0,1],translation:[0,0,0]},width:2,height:1}

summon minecraft:marker 18.5 71.0 30.00 {Tags:["ff_task_book_shelf_damage_origin"]}
execute positioned 18.0 71.0 29.0 run tag @e[dx=0,dy=0,dz=0,type=minecraft:player,gamemode=!spectator] add ff_task_book_shelf_display_push
execute as @a[tag=ff_task_book_shelf_display_push] at @s run tp @s ~ 72.0 ~
execute as @a[tag=ff_task_book_shelf_display_push] run damage @s 0.001 minecraft:mob_attack by @e[limit=1,type=minecraft:marker,tag=ff_task_book_shelf_damage_origin]
tag @a[tag=ff_task_book_shelf_display_push] remove ff_task_book_shelf_display_push
kill @e[type=minecraft:marker,tag=ff_task_book_shelf_damage_origin]
