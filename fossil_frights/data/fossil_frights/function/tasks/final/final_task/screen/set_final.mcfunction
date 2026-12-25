function fossil_frights:tasks/final/final_task/screen/cleanup

execute if score $final_task_dino ff_task_state matches 1 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.pterodactyl"}
execute if score $final_task_dino ff_task_state matches 2 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.plesiosaur"}
execute if score $final_task_dino ff_task_state matches 3 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.trike"}
execute if score $final_task_dino ff_task_state matches 4 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.sniffer"}
execute if score $final_task_dino ff_task_state matches 5 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.t-rex"}
execute if score $final_task_dino ff_task_state matches 6 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.velociraptor"}

execute if score $final_task_item ff_task_state matches 1 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.instant_coffee"}
execute if score $final_task_item ff_task_state matches 2 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.fish_food"}
execute if score $final_task_item ff_task_state matches 3 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.dry_ice"}
execute if score $final_task_item ff_task_state matches 4 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.fire_tablet"}
execute if score $final_task_item ff_task_state matches 5 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.soap"}
execute if score $final_task_item ff_task_state matches 6 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.chlorine_tablet"}
execute if score $final_task_item ff_task_state matches 7 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.fertilizer"}
execute if score $final_task_item ff_task_state matches 8 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.pink_jelly"}
execute if score $final_task_item ff_task_state matches 9 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.febreeze_rod"}
execute if score $final_task_item ff_task_state matches 10 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.leather"}
execute if score $final_task_item ff_task_state matches 11 run data modify storage fossil_frights:final_task screen_item_text set value {translate:"ff.item.cotton_candy"}

summon minecraft:text_display -19.5 108.10 63.97 {Tags:["ff_final_screen"],Rotation:[180,0],view_range:16,background:0,shadow:true,brightness:{sky:15,block:15},line_width:170,transformation:{right_rotation:[0,0,0,1],scale:[0.90,0.90,0.90],left_rotation:[0,0,0,1],translation:[0,0,0]},text:[{translate:"ff.final_task.screen.dna",color:"yellow",with:[{storage:"fossil_frights:final_task",nbt:"screen_dino_text",interpret:true}]}]}
execute if score $final_task_item_done ff_task_state matches 1 run summon minecraft:text_display -19.5 107.90 63.97 {Tags:["ff_final_screen"],Rotation:[180,0],view_range:16,background:0,shadow:true,brightness:{sky:15,block:15},line_width:170,transformation:{right_rotation:[0,0,0,1],scale:[0.80,0.80,0.80],left_rotation:[0,0,0,1],translation:[0,0,0]},text:[{translate:"ff.final_task.screen.item",color:"gray",strikethrough:true,with:[{storage:"fossil_frights:final_task",nbt:"screen_item_text",interpret:true}]}]}
execute unless score $final_task_item_done ff_task_state matches 1 run summon minecraft:text_display -19.5 107.90 63.97 {Tags:["ff_final_screen"],Rotation:[180,0],view_range:16,background:0,shadow:true,brightness:{sky:15,block:15},line_width:170,transformation:{right_rotation:[0,0,0,1],scale:[0.80,0.80,0.80],left_rotation:[0,0,0,1],translation:[0,0,0]},text:[{translate:"ff.final_task.screen.item",color:"white",with:[{storage:"fossil_frights:final_task",nbt:"screen_item_text",interpret:true}]}]}

data remove storage fossil_frights:final_task screen_dino_text
data remove storage fossil_frights:final_task screen_item_text
