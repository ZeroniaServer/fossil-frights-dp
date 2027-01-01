function fossil_frights:tasks/final/final_task/screen/cleanup
execute positioned -19.5 108.0 63.996 rotated 180 0 run function fossil_frights:items/util/summon_item_display {loot_table:"fossil_frights:display/lab/screen_scan_lines",nbt:{Tags:["ff_final_screen"]}}

execute if score $final_task_dino ff_task_state matches 1 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.pterodactyl"}
execute if score $final_task_dino ff_task_state matches 2 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.plesiosaur"}
execute if score $final_task_dino ff_task_state matches 3 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.trike"}
execute if score $final_task_dino ff_task_state matches 4 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.sniffer"}
execute if score $final_task_dino ff_task_state matches 5 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.t-rex"}
execute if score $final_task_dino ff_task_state matches 6 run data modify storage fossil_frights:final_task screen_dino_text set value {translate:"ff.final_task.clone.velociraptor"}

item fill block 0 0 0 container.0 with air
execute if score $final_task_item ff_task_state matches 1 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/instant_coffee
execute if score $final_task_item ff_task_state matches 2 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/fish_food
execute if score $final_task_item ff_task_state matches 3 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/dry_ice
execute if score $final_task_item ff_task_state matches 4 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/fire_tablet
execute if score $final_task_item ff_task_state matches 5 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/soap
execute if score $final_task_item ff_task_state matches 6 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/chlorine_tablet
execute if score $final_task_item ff_task_state matches 7 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/fertilizer
execute if score $final_task_item ff_task_state matches 8 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/pink_jelly
execute if score $final_task_item ff_task_state matches 9 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/febreeze_rod
execute if score $final_task_item ff_task_state matches 10 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/leather
execute if score $final_task_item ff_task_state matches 11 run loot replace block 0 0 0 container.0 1 loot fossil_frights:items/storage/cotton_candy

summon minecraft:item -19.5 107.0 65.0 {Tags:["ff_final_task_item"],Item:{id:"minecraft:stone"},Age:6000}
item override entity @e[limit=1,type=minecraft:item,tag=ff_final_task_item] contents from block 0 0 0 container.0
item override block 0 0 0 container.1 with minecraft:stone[custom_name="???"]
execute as @e[limit=1,type=minecraft:item,tag=ff_final_task_item] run loot replace block 0 0 0 container.1 1 loot {pools:[{rolls:1,entries:[{type:"minecraft:item",name:"minecraft:stone",modifier:{type:"minecraft:set_name",entity:"this",name:{selector:"@s",color:"white"}}}]}]}
data modify storage fossil_frights:final_task screen_item_text set value "???"
data modify storage fossil_frights:final_task screen_item_text set from block 0 0 0 Items[{Slot:1b}].components.minecraft:custom_name

summon minecraft:text_display -19.5 108.25 63.997 {Tags:["ff_final_screen"],Rotation:[180,0],view_range:16,background:0,shadow:true,brightness:{sky:15,block:15},line_width:170,transformation:{right_rotation:[0,0,0,1],scale:[0.90,0.90,0.90],left_rotation:[0,0,0,1],translation:[0,0,0]},text:[{translate:"ff.final_task.screen.dna",color:"yellow",with:[{storage:"fossil_frights:final_task",nbt:"screen_dino_text",interpret:true}]}]}
execute if score $final_task_item_done ff_task_state matches 1 run summon minecraft:text_display -19.5 108.05 63.997 {Tags:["ff_final_screen"],Rotation:[180,0],view_range:16,background:0,shadow:true,brightness:{sky:15,block:15},line_width:170,transformation:{right_rotation:[0,0,0,1],scale:[0.80,0.80,0.80],left_rotation:[0,0,0,1],translation:[0,0,0]},text:[{translate:"ff.final_task.screen.item",color:"gray",strikethrough:true,with:[{storage:"fossil_frights:final_task",nbt:"screen_item_text",interpret:true}]}]}
execute unless score $final_task_item_done ff_task_state matches 1 run summon minecraft:text_display -19.5 108.05 63.997 {Tags:["ff_final_screen"],Rotation:[180,0],view_range:16,background:0,shadow:true,brightness:{sky:15,block:15},line_width:170,transformation:{right_rotation:[0,0,0,1],scale:[0.80,0.80,0.80],left_rotation:[0,0,0,1],translation:[0,0,0]},text:[{translate:"ff.final_task.screen.item",color:"white",with:[{storage:"fossil_frights:final_task",nbt:"screen_item_text",interpret:true}]}]}

data remove storage fossil_frights:final_task screen_dino_text
data remove storage fossil_frights:final_task screen_item_text

summon minecraft:item_display -19.0 107.6 63.999 {Tags:["ff_final_screen","ff_final_screen.egg"],Rotation:[0,0],item_display:"gui",brightness:{block:15,sky:15},transformation:{right_rotation:[0,0,0,1],scale:[0.6,0.6,0.001],left_rotation:[0,0,0,1],translation:[0,0,0]}}
execute if score $final_task_dino ff_task_state matches 1 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.egg] contents loot fossil_frights:display/dino_egg/pterodactyl
execute if score $final_task_dino ff_task_state matches 2 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.egg] contents loot fossil_frights:display/dino_egg/plesiosaur
execute if score $final_task_dino ff_task_state matches 3 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.egg] contents loot fossil_frights:display/dino_egg/trike
execute if score $final_task_dino ff_task_state matches 4 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.egg] contents loot fossil_frights:display/dino_egg/sniffer
execute if score $final_task_dino ff_task_state matches 5 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.egg] contents loot fossil_frights:display/dino_egg/t_rex
execute if score $final_task_dino ff_task_state matches 6 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.egg] contents loot fossil_frights:display/dino_egg/velociraptor

summon minecraft:item_display -19.35 107.8 63.998 {Tags:["ff_final_screen","ff_final_screen.cloth"],Rotation:[0,0],item_display:"gui",brightness:{block:15,sky:15},transformation:{right_rotation:[0,0,0,1],scale:[0.3,0.3,0.001],left_rotation:[0,0,0,1],translation:[0,0,0]}}
execute if score $final_task_dino ff_task_state matches 1 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.cloth] contents loot fossil_frights:items/dna_cloth/pterodactyl
execute if score $final_task_dino ff_task_state matches 2 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.cloth] contents loot fossil_frights:items/dna_cloth/plesiosaur
execute if score $final_task_dino ff_task_state matches 3 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.cloth] contents loot fossil_frights:items/dna_cloth/trike
execute if score $final_task_dino ff_task_state matches 4 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.cloth] contents loot fossil_frights:items/dna_cloth/sniffer
execute if score $final_task_dino ff_task_state matches 5 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.cloth] contents loot fossil_frights:items/dna_cloth/t_rex
execute if score $final_task_dino ff_task_state matches 6 run loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.cloth] contents loot fossil_frights:items/dna_cloth/velociraptor

summon minecraft:item_display -20.0 107.6 63.999 {Tags:["ff_final_screen","ff_final_screen.item"],Rotation:[0,0],item_display:"gui",brightness:{block:15,sky:15},transformation:{right_rotation:[0,0,0,1],scale:[0.6,0.6,0.001],left_rotation:[0,0,0,1],translation:[0,0,0]}}
item override entity @e[limit=1,type=minecraft:item_display,tag=ff_final_screen.item] contents from block 0 0 0 container.0

function fossil_frights:tasks/final/final_task/screen/interference/spawn_batch
