scoreboard players set $day_tracker_flash ff_dummy 0
execute if score $day_flash ff_day matches ..9 run scoreboard players set $day_tracker_flash ff_dummy 1
scoreboard players set $day_tracker_running ff_dummy 0
execute if predicate fossil_frights:game_state/game_running run scoreboard players set $day_tracker_running ff_dummy 1
scoreboard players set $day_tracker_dirty ff_dummy 0
execute unless score $day_tracker_current_prev ff_dummy = $day_current ff_day run scoreboard players set $day_tracker_dirty ff_dummy 1
execute unless score $day_tracker_active_prev ff_dummy = $day_active ff_day run scoreboard players set $day_tracker_dirty ff_dummy 1
execute unless score $day_tracker_flash_prev ff_dummy = $day_tracker_flash ff_dummy run scoreboard players set $day_tracker_dirty ff_dummy 1
execute unless score $day_tracker_running_prev ff_dummy = $day_tracker_running ff_dummy run scoreboard players set $day_tracker_dirty ff_dummy 1
execute if score $day_tracker_dirty ff_dummy matches 1 run function fossil_frights:game/start_room/day_tracker/refresh
scoreboard players operation $day_tracker_current_prev ff_dummy = $day_current ff_day
scoreboard players operation $day_tracker_active_prev ff_dummy = $day_active ff_day
scoreboard players operation $day_tracker_flash_prev ff_dummy = $day_tracker_flash ff_dummy
scoreboard players operation $day_tracker_running_prev ff_dummy = $day_tracker_running ff_dummy
