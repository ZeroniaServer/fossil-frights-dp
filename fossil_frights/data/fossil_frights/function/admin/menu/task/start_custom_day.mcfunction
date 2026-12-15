scoreboard players set $custom_day_active ff_day 1
scoreboard players set $day_timer ff_day 0
scoreboard players set $day_timer_offset ff_day 0
scoreboard players set $day_stopwatch_active ff_day 0
stopwatch remove fossil_frights:day_duration
execute store success score $day_stopwatch_active ff_day run stopwatch create fossil_frights:day_duration
scoreboard players set $day_active ff_day 1
scoreboard players set $day_flash ff_day 0
scoreboard players set $idle_ticks ff_game_state 0
execute as @a[predicate=fossil_frights:player/team/guard] run function fossil_frights:items/key/refresh_inventory
clear @a[predicate=fossil_frights:player/team/guard] minecraft:written_book
kill @e[type=minecraft:item,predicate=fossil_frights:entity/contents/vanilla/written_book]
function fossil_frights:tasks/task_book_shelf/clear
function fossil_frights:tasks/reset
function fossil_frights:tasks/tracker/show
function fossil_frights:tasks/tracker/refresh
function fossil_frights:game/start_room/locked_door/clear
execute as @a[predicate=fossil_frights:player/team/guard] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.5
function fossil_frights:game/bossbar/set_day
function fossil_frights:game/time/start_night
function fossil_frights:game/start_room/day_tracker/refresh
function fossil_frights:game/start_room/day_button/refresh
function fossil_frights:game/start_room/settings/board/refresh
