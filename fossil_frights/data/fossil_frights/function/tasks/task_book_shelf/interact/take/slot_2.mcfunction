execute unless items block 18 68 29 container.2 * run return 0

tag @s add ff_bookshelf_acknowledged
swing @s mainhand
execute at @s run playsound minecraft:block.chiseled_bookshelf.pickup player @a

loot give @s mine 18 68 29 stone[custom_data={drop_contents:{slot:2}}]
item fill block 18 68 29 container.2 with air
function fossil_frights:tasks/task_book_shelf/update
