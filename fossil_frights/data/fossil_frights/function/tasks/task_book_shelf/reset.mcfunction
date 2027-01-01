setblock 18 68 29 minecraft:chiseled_bookshelf{} strict

function fossil_frights:tasks/task_book_shelf/bookshelf_creature/cleanup

kill @e[type=minecraft:item_display,tag=ff_task_book_shelf_display]
execute positioned 18.5 71.0 28.5 rotated 180 0 run function fossil_frights:items/util/summon_item_display {loot_table:"fossil_frights:display/start_room/task_book_shelf",nbt:{Tags:["ff_task_book_shelf_display"],transformation:{left_rotation:[0,0,0,1],translation:[0,0.5,-0.999],right_rotation:[0,0,0,1],scale:[1,1,1]},width:1,height:1}}
function fossil_frights:tasks/task_book_shelf/update

function fossil_frights:display/task_book_shelf/show
