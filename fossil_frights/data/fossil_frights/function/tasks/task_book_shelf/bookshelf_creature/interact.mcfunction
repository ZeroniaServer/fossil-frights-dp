advancement revoke @s only fossil_frights:bookshelf_creature/interact

execute at @e[type=minecraft:strider,tag=ff_bookshelf_creature] run particle minecraft:poof ~ ~1 ~ 0.45 0.75 0.45 0.08 32 force
execute at @e[type=minecraft:strider,tag=ff_bookshelf_creature] run particle minecraft:block{block_state:"minecraft:chiseled_bookshelf"} ~ ~1 ~ 0.45 0.75 0.45 0.08 32 force

function fossil_frights:tasks/task_book_shelf/bookshelf_creature/cleanup

execute at @s run playsound minecraft:block.chiseled_bookshelf.pickup player @a
loot give @s mine 18 68 29 stone[custom_data={drop_contents:true}]
item fill block 18 68 29 container.* with air
function fossil_frights:tasks/task_book_shelf/update
