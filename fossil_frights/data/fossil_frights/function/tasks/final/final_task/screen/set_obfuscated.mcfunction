function fossil_frights:tasks/final/final_task/screen/cleanup
execute positioned -19.5 108.0 63.996 rotated 180 0 run function fossil_frights:items/util/summon_item_display {loot_table:"fossil_frights:display/lab/screen_scan_lines",nbt:{Tags:["ff_final_screen"]}}

data modify storage fossil_frights:final_task screen_dino_text set value {text:"??????????",obfuscated:true}

data modify storage fossil_frights:final_task screen_item_text set value {text:"??????????",obfuscated:true}

summon minecraft:text_display -19.5 108.25 63.997 {Tags:["ff_final_screen"],Rotation:[180,0],view_range:16,background:0,shadow:true,brightness:{sky:15,block:15},line_width:170,transformation:{right_rotation:[0,0,0,1],scale:[0.90,0.90,0.90],left_rotation:[0,0,0,1],translation:[0,0,0]},text:[{translate:"ff.final_task.screen.dna",color:"yellow",with:[{storage:"fossil_frights:final_task",nbt:"screen_dino_text",interpret:true}]}]}
execute if score $final_task_item_done ff_task_state matches 1 run summon minecraft:text_display -19.5 108.05 63.997 {Tags:["ff_final_screen"],Rotation:[180,0],view_range:16,background:0,shadow:true,brightness:{sky:15,block:15},line_width:170,transformation:{right_rotation:[0,0,0,1],scale:[0.80,0.80,0.80],left_rotation:[0,0,0,1],translation:[0,0,0]},text:[{translate:"ff.final_task.screen.item",color:"gray",strikethrough:true,with:[{storage:"fossil_frights:final_task",nbt:"screen_item_text",interpret:true}]}]}
execute unless score $final_task_item_done ff_task_state matches 1 run summon minecraft:text_display -19.5 108.05 63.997 {Tags:["ff_final_screen"],Rotation:[180,0],view_range:16,background:0,shadow:true,brightness:{sky:15,block:15},line_width:170,transformation:{right_rotation:[0,0,0,1],scale:[0.80,0.80,0.80],left_rotation:[0,0,0,1],translation:[0,0,0]},text:[{translate:"ff.final_task.screen.item",color:"white",with:[{storage:"fossil_frights:final_task",nbt:"screen_item_text",interpret:true}]}]}

data remove storage fossil_frights:final_task screen_dino_text
data remove storage fossil_frights:final_task screen_item_text
