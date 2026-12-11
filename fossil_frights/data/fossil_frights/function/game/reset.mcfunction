function fossil_frights:game/rejoin/cleanup/all
function fossil_frights:cameras/reset
execute if entity @s[tag=ff_tp_dispatch] unless score @s ff_tp_action matches 24 run return 0
execute if entity @s[tag=ff_tp_dispatch] if score @s ff_tp_action matches 24 run tp @s 0 80 0 0 0
execute if entity @s[tag=ff_tp_dispatch] if score @s ff_tp_action matches 24 if score $defeat_anim ff_game_state matches 1 run schedule function fossil_frights:animations/defeat/stop 1t
execute if entity @s[tag=ff_tp_dispatch] run return 0

function fossil_frights:run_breakdown/finish/defeat
execute unless predicate fossil_frights:game_state/party_mode_active if score $day_current ff_day matches 1 if score $speedrunner_restart_window ff_game_state matches 1.. run advancement grant @a[predicate=fossil_frights:player/team/guard] only fossil_frights:02_achievements/speedrunner
execute as @e[type=minecraft:item_display,tag=ff_anvil_outline] run data modify entity @s view_range set value 0
function fossil_frights:game/reset/hazards
function fossil_frights:game/reset/cleanup_dropped_items
kill @e[type=minecraft:text_display,tag=ff_death_skull]
kill @e[type=minecraft:text_display,tag=ff_thief_death_skull]
function fossil_frights:player/bouncy_lily_pad/reset
function fossil_frights:items/hoverboard/cleanup
execute as @e[type=minecraft:item_display,tag=ff_pizza_box] run function fossil_frights:interactions/pizza_box/reset
function fossil_frights:tasks/reset
function fossil_frights:tasks/final/naughty_or_nice/door/closed
kill @e[tag=purple_mobs]
scoreboard players set $ancient_portal_timer ff_task_state 0
execute as @e[type=#fossil_frights:display_entities,tag=ff_ancient_portal] run data modify entity @s view_range set value 0
function fossil_frights:tasks/medium/feed_parrot/cleanup
function fossil_frights:game/bossbar/clear
function fossil_frights:animations/bunny_slippers/reset
function fossil_frights:animations/game_start/stop
execute unless score $defeat_anim ff_game_state matches 1 run function fossil_frights:animations/defeat/stop
function fossil_frights:animations/credits/cleanup
function fossil_frights:game/frights/worldborder/reset
function fossil_frights:game/time/start_rest
function fossil_frights:game/frights/timer/reset
execute unless score $heist_duel_swap ff_game_state matches 1 run function fossil_frights:animations/front_door/open
function fossil_frights:animations/dinocoin/crane/reset
function fossil_frights:animations/dinocoin/sarcophagus/reset
function fossil_frights:animations/dinocoin/crab/reset
function fossil_frights:animations/dinocoin/good_karma/reset
function fossil_frights:animations/dinocoin/vending_machine/setup
function fossil_frights:frights/bats/reset
function fossil_frights:frights/puffer/reset
function fossil_frights:frights/creeper/reset
function fossil_frights:frights/skeleton/reset
function fossil_frights:frights/bogged/reset
function fossil_frights:frights/spider/reset
function fossil_frights:frights/herobrine/reset
function fossil_frights:frights/falling_bone/reset
function fossil_frights:animations/velociraptor_skull/reset_rotation
function fossil_frights:game/heists/reset/blocks
stopsound @a record fossil_frights:heists.music
stopsound @a music fossil_frights:ff_night_shift
stopsound @a master fossil_frights:ff_night_shift
stopsound @a record fossil_frights:ff_night_shift
execute if score $run_multiplayer ff_game_state matches 0 as @a[predicate=fossil_frights:player/team/guard] run function fossil_frights:leaderboards/update_top_day_from_current
execute if score $run_multiplayer ff_game_state matches 0 run function fossil_frights:leaderboards/display/refresh
execute unless score $victory_complete ff_game_state matches 1 run function fossil_frights:messages/game/exit_day_reached
execute unless score $heist_duel_swap ff_game_state matches 1 run function fossil_frights:game/reset/spectators
scoreboard players reset @a ff_fright_timer
gamemode adventure @a[predicate=fossil_frights:player/is_playing]
execute as @a[predicate=fossil_frights:player/is_playing] run attribute @s minecraft:scale base reset
execute as @a[predicate=fossil_frights:player/is_playing] run function fossil_frights:player/effects/lobby_reset
scoreboard players reset @a[predicate=fossil_frights:player/is_playing] ff_key_cooldown
scoreboard players set @a[predicate=fossil_frights:player/is_playing] ff_speedrun_delta 0
scoreboard players set @a[predicate=fossil_frights:player/is_playing] ff_speedrun_sign 0
title @a[predicate=fossil_frights:player/is_playing] subtitle ""
execute as @a[predicate=fossil_frights:player/is_playing] run function fossil_frights:player/actionbar/clear
clear @a[predicate=fossil_frights:player/is_playing] *
execute as @a[predicate=fossil_frights:player/is_playing,tag=!ff_fade_tp_active] run title @s times 5 3 10
execute as @a[predicate=fossil_frights:player/is_playing,tag=!ff_fade_tp_active] run title @s title {"text":"","font":"fossil_frights:title_overlays/fade_black","italic":false,"shadow_color":0}
execute unless score $heist_duel_swap ff_game_state matches 1 run scoreboard players set @a[predicate=fossil_frights:player/is_playing,tag=!ff_fade_tp_active] ff_tp_action 24
execute unless score $heist_duel_swap ff_game_state matches 1 run scoreboard players set @a[scores={ff_tp_action=24},tag=!ff_fade_tp_active] ff_tp_delay 18
execute unless score $heist_duel_swap ff_game_state matches 1 run tag @a[scores={ff_tp_action=24},tag=!ff_fade_tp_active] add ff_fade_tp_active
execute unless score $heist_duel_swap ff_game_state matches 1 as @a[predicate=fossil_frights:player/is_playing] run spawnpoint @s 0 80 0
execute unless score $heist_duel_swap ff_game_state matches 1 as @a[predicate=fossil_frights:player/is_playing] run function fossil_frights:items/plushies/restore
execute as @a[tag=ff_camera_remote_active] run function fossil_frights:items/heists/camera_remote/exit
tag @a[predicate=fossil_frights:player/is_playing] remove ff_forced_spectate
tag @a[predicate=fossil_frights:player/is_playing] remove ff_camera_remote_active
tag @a[predicate=fossil_frights:player/is_playing] remove ff_muted_chat
execute unless score $heist_duel_swap ff_game_state matches 1 as @a[predicate=fossil_frights:player/is_playing] run function fossil_frights:player/set_team/lobby
function fossil_frights:game/party/reset
function fossil_frights:game/heists/reset/main
scoreboard players set $active_set ff_game_state 0
scoreboard players set $game_running ff_game_state 0
scoreboard players set $crane_wait ff_game_state 0
scoreboard players set $crane_rat_cooldown ff_game_state 0
scoreboard players set $sarcophagus_timer ff_game_state 0
scoreboard players set $sarcophagus_prompt_cooldown ff_game_state 0
scoreboard players set $idle_ticks ff_game_state 0
scoreboard players set $idle_queue_present ff_game_state 0
scoreboard players set $speedrunner_restart_window ff_game_state 0
scoreboard players set $run_admin_modified ff_game_state 0
scoreboard players set $victory_complete ff_game_state 0
scoreboard players set $speedrun_victory_blink ff_speedrun_blink 0
scoreboard players set $defeat_lock ff_game_state 0
scoreboard players set $day_result ff_day 0
scoreboard players set $day_current ff_day 0
scoreboard players set $day_timer ff_day 0
scoreboard players set $day_active ff_day 0
scoreboard players set $custom_day_active ff_day 0
scoreboard players set $day_flash ff_day 0
scoreboard players set $time_anim_resume_cycle ff_day 0
scoreboard players set $active ff_active_uuid_0 0
scoreboard players set $active ff_active_uuid_1 0
scoreboard players set $active ff_active_uuid_2 0
scoreboard players set $active ff_active_uuid_3 0
function fossil_frights:game/start_room/day_tracker/refresh
function fossil_frights:game/start_room/day_button/refresh
function fossil_frights:game/start_room/settings/board/refresh
function fossil_frights:tasks/tracker/hide
execute unless score $heist_duel_swap ff_game_state matches 1 run function fossil_frights:join/queue/maybe_notify_next
function fossil_frights:interactions/door/close_all
function fossil_frights:interactions/fence_gate/reset
function fossil_frights:cameras/update_camera_models
function fossil_frights:tasks/task_book_shelf/reset
function fossil_frights:game/heists/alarm_effects/stop
schedule function fossil_frights:game/reset_all_interaction_entity_memories 1t
function fossil_frights:join/thief/reset_invisimask_pool
function fossil_frights:animations/security_gate/load
execute unless score $heist_duel_swap ff_game_state matches 1 run function fossil_frights:frightmas/santasaurus/reset
execute unless score $heist_duel_swap ff_game_state matches 1 run function fossil_frights:frightmas/elfsembly_line/reset
execute unless score $heist_duel_swap ff_game_state matches 1 run function fossil_frights:frightmas/barytender/reset
