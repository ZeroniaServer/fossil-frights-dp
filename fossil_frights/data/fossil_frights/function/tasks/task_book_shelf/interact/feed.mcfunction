execute store success score #mainhand ff_dummy if items entity @s weapon.mainhand *[custom_data~{ff_bookshelf_food:true}]

execute if score #mainhand ff_dummy matches 1 run swing @s mainhand
execute if score #mainhand ff_dummy matches 1 run item modify entity @s weapon.mainhand fossil_frights:deduct_1

execute if score #mainhand ff_dummy matches 0 run swing @s offhand
execute if score #mainhand ff_dummy matches 0 run item modify entity @s weapon.offhand fossil_frights:deduct_1

execute at @s run playsound minecraft:block.chiseled_bookshelf.insert player @a

execute positioned 18.5 70.0 28.5 run particle minecraft:poof ~ ~ ~ 0.45 0.75 0.45 0.08 32 force
execute positioned 18.5 70.0 28.5 run particle minecraft:block{block_state:"minecraft:chiseled_bookshelf"} ~ ~ ~ 0.45 0.75 0.45 0.08 32 force
execute positioned 18.5 70.0 28.5 run playsound minecraft:entity.creaking.activate master @a ~ ~ ~ 1 1
execute positioned 18.5 70.0 28.5 run function fossil_frights:tasks/task_book_shelf/bookshelf_creature/passive/summon
