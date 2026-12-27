scoreboard players set #bookshelf_creature_seen ff_task_book_shelf 1

function fossil_frights:messages/bookshelf_creature/hey

execute positioned 18.5 70.0 28.5 run particle minecraft:poof ~ ~ ~ 0.45 0.75 0.45 0.08 32 force
execute positioned 18.5 70.0 28.5 run particle minecraft:block{block_state:"minecraft:chiseled_bookshelf"} ~ ~ ~ 0.45 0.75 0.45 0.08 32 force
execute positioned 18.5 70.0 28.5 run playsound minecraft:entity.creaking.activate master @a ~ ~ ~ 1 1
execute positioned 18.5 70.0 28.5 run function fossil_frights:tasks/task_book_shelf/bookshelf_creature/chasing/summon
