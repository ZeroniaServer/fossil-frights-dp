execute store success score #bookshelf_has_books ff_task_book_shelf if items block 18 68 29 container.* *
execute if score #bookshelf_has_books ff_task_book_shelf matches 0 if score #bookshelf_creature_active ff_global matches 1 run function fossil_frights:tasks/task_book_shelf/bookshelf_creature/cleanup
execute if score #bookshelf_has_books ff_task_book_shelf matches 0 run function fossil_frights:tasks/task_book_shelf/onboarding_marker/hide
execute if score #bookshelf_has_books ff_task_book_shelf matches 0 run function fossil_frights:tasks/task_book_shelf/onboarding_marker/actionbar
execute if score #bookshelf_has_books ff_task_book_shelf matches 0 run return 0

execute unless entity @a[limit=1,predicate=fossil_frights:player/team/guard,tag=!ff_bookshelf_acknowledged] if score #bookshelf_creature_active ff_global matches 1 run function fossil_frights:tasks/task_book_shelf/bookshelf_creature/cleanup
execute unless entity @a[limit=1,predicate=fossil_frights:player/team/guard,tag=!ff_bookshelf_acknowledged] run function fossil_frights:tasks/task_book_shelf/onboarding_marker/hide
execute if entity @a[predicate=fossil_frights:player/team/guard,tag=!ff_bookshelf_acknowledged] run function fossil_frights:tasks/task_book_shelf/onboarding_marker/show

execute unless predicate fossil_frights:game_state/party_mode_active if score #bookshelf_creature_seen ff_task_book_shelf matches 1 if score #bookshelf_creature_active ff_global matches 1 if entity @a[limit=1,predicate=fossil_frights:player/team/guard,tag=!ff_bookshelf_acknowledged,predicate=fossil_frights:location/room/start_room] run function fossil_frights:tasks/task_book_shelf/bookshelf_creature/cleanup
execute unless predicate fossil_frights:game_state/party_mode_active unless score #bookshelf_creature_seen ff_task_book_shelf matches 1 if entity @a[limit=1,predicate=fossil_frights:player/team/guard,tag=!ff_bookshelf_acknowledged] unless entity @a[limit=1,predicate=fossil_frights:player/team/guard,tag=!ff_bookshelf_acknowledged,predicate=fossil_frights:location/room/start_room] run function fossil_frights:tasks/task_book_shelf/onboarding_marker/spawn_chasing_bookshelf_creature

execute if score $day_timer ff_day matches 3600.. run scoreboard players add $bookshelf_onboarding_marker_flash ff_day 1
execute if score $bookshelf_onboarding_marker_flash ff_day matches 40.. run scoreboard players set $bookshelf_onboarding_marker_flash ff_day 0
execute if score $bookshelf_onboarding_marker_flash ff_day matches ..19 run function fossil_frights:tasks/task_book_shelf/onboarding_marker/show
execute if score $bookshelf_onboarding_marker_flash ff_day matches 20..39 run function fossil_frights:tasks/task_book_shelf/onboarding_marker/hide

function fossil_frights:tasks/task_book_shelf/onboarding_marker/actionbar
