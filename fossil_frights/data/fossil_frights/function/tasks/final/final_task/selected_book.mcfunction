execute if score $final_task_dino ff_task_state matches 1 run loot insert 18 68 29 loot fossil_frights:items/task_books/final/pterodactyl_clone
execute if score $final_task_dino ff_task_state matches 2 run loot insert 18 68 29 loot fossil_frights:items/task_books/final/plesiosaur_clone
execute if score $final_task_dino ff_task_state matches 3 run loot insert 18 68 29 loot fossil_frights:items/task_books/final/trike_clone
execute if score $final_task_dino ff_task_state matches 4 run loot insert 18 68 29 loot fossil_frights:items/task_books/final/sniffer_clone
execute if score $final_task_dino ff_task_state matches 5 run loot insert 18 68 29 loot fossil_frights:items/task_books/final/t_rex_clone
execute if score $final_task_dino ff_task_state matches 6 run function fossil_frights:tasks/task_book_shelf/insert_from_loot_table {loot_table:"fossil_frights:items/task_books/final/velociraptor_clone"}
