# Bookshelf Creature:
# Spawn when exiting startroom and no ff_bookshelf_acknowledged tag
# Glow when player is 24+ blocks away.
# Teleport behind player at 36+ blocks away.

execute as @e[type=minecraft:item_display,tag=ff_bookshelf_creature.head] at @s run function fossil_frights:tasks/task_book_shelf/bookshelf_creature/head_tick
execute as @e[type=minecraft:vindicator,tag=ff_bookshelf_creature.driver] at @s run function fossil_frights:tasks/task_book_shelf/bookshelf_creature/driver_tick

execute if entity @e[limit=1,tag=ff_bookshelf_creature] run schedule function fossil_frights:tasks/task_book_shelf/bookshelf_creature/tick 1t
