advancement revoke @s only fossil_frights:start_room/task_book_shelf/interact_with_slot_3

# Pick up
execute if predicate fossil_frights:player/input/sneak if items block 18 68 29 container.* * run return run function fossil_frights:tasks/task_book_shelf/interact/take/all
execute if items block 18 68 29 container.3 * run return run function fossil_frights:tasks/task_book_shelf/interact/take/slot_3

# Insert / use item
execute unless items entity @s weapon.* *[custom_data~{ff_task_book:{}}|custom_data~{ff_bookshelf_food:true}] run return 0
execute if items entity @s fossil_frights:player/first_filled_hand *[custom_data~{ff_task_book:{}}] run return run function fossil_frights:tasks/task_book_shelf/interact/insert/slot_3
execute if items entity @s fossil_frights:player/first_filled_hand *[custom_data~{ff_bookshelf_food:true}] run return run function fossil_frights:tasks/task_book_shelf/interact/feed

execute if items entity @s weapon.* *[custom_data~{ff_task_book:{}}] run return run function fossil_frights:tasks/task_book_shelf/interact/insert/slot_3
execute if items entity @s weapon.* *[custom_data~{ff_bookshelf_food:true}] run return run function fossil_frights:tasks/task_book_shelf/interact/feed
