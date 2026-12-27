execute if items block 18 68 29 container.0 * run return 0

execute store success score #mainhand ff_dummy if items entity @s weapon.mainhand *[custom_data~{ff_task_book:{}}]

execute if score #mainhand ff_dummy matches 1 run swing @s mainhand
execute if score #mainhand ff_dummy matches 1 run item override block 18 68 29 container.0 from entity @s weapon.mainhand
execute if score #mainhand ff_dummy matches 1 run item fill entity @s weapon.mainhand with air

execute if score #mainhand ff_dummy matches 0 run swing @s offhand
execute if score #mainhand ff_dummy matches 0 run item override block 18 68 29 container.0 from entity @s weapon.offhand
execute if score #mainhand ff_dummy matches 0 run item fill entity @s weapon.offhand with air

function fossil_frights:tasks/task_book_shelf/update

execute at @s run playsound minecraft:block.chiseled_bookshelf.insert player @a
