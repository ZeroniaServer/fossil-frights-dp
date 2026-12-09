function fossil_frights:game/meganog/reset
tag @a remove ff_has_dinonog
function fossil_frights:game/heists/loot/reset_avalanche_lock
function fossil_frights:game/heists/detonator/cleanup
function fossil_frights:game/rejoin/cleanup/all
scoreboard players reset * ff_heist_guard_key_id
scoreboard players set $heist_stopwatch_active ff_heist 0
stopwatch remove fossil_frights:heist_round
function fossil_frights:join/join_pads/clear
scoreboard players set $join_pad_mode ff_game_state 0
function fossil_frights:game/start_room/locked_door/clear
function fossil_frights:game/heists/capture_point/clear
execute unless score $heist_duel_swap ff_game_state matches 1 run function fossil_frights:game/heists/loot/reset
function fossil_frights:game/heists/loot/secure_loot/reset
clear @a *[custom_data~{itemID:"lady_bug"}]
kill @e[type=minecraft:item,predicate=fossil_frights:entity/contents/lady_bug]
kill @e[type=minecraft:item,tag=ff_heist_guard_coin]
kill @e[type=minecraft:armor_stand,tag=ff_loot_compass_target]
scoreboard players set $heist_compass_available ff_compass 0
scoreboard players set $heist_compass_available_prev ff_compass -1
scoreboard players set $heist_compass_available_hash ff_compass 0
scoreboard players set $heist_compass_available_hash_prev ff_compass -1
scoreboard players set $heist_compass_counting ff_compass 0
schedule clear fossil_frights:game/heists/start_reveal/next
schedule clear fossil_frights:game/heists/start_reveal/goodluck
schedule clear fossil_frights:game/heists/start_reveal/go
kill @e[type=minecraft:marker,tag=ff_ice_cannon]
kill @e[type=minecraft:block_display,tag=ff_ice_cannon_block]
kill @e[type=minecraft:block_display,tag=ff_ice_freeze]
function fossil_frights:items/heists/trap/types/freeze/item/cleanup
kill @e[type=minecraft:marker,tag=ff_trap]
kill @e[type=minecraft:armor_stand,tag=ff_trap_floor_finder]
tag @a remove ff_trap_place_pending
tp @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy] 0 -200 0
kill @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy]
execute as @a[tag=ff_camera_remote_active] run function fossil_frights:items/heists/camera_remote/exit
effect clear @a[predicate=fossil_frights:player/team/thief] minecraft:invisibility
execute as @a[predicate=fossil_frights:player/team/thief] run function fossil_frights:game/heists/invisibility_fx/check_player
execute as @a[predicate=fossil_frights:player/is_playing] run function fossil_frights:player/reset_attributes
execute as @a[predicate=fossil_frights:player/is_playing] run function fossil_frights:player/reset_effects
scoreboard players reset @a ff_heist_punch_cd
scoreboard players set @a ff_heist_punch_fx 0
scoreboard players reset @a ff_heist_invis_ticks
scoreboard players set @a ff_heist_invisipunches 0
scoreboard players set @a ff_heist_stolen_keys 0
scoreboard players reset @a ff_heist_loot_captured_round
scoreboard players reset @a ff_heist_keyed_loot_captured_round
scoreboard players reset @a ff_heist_keys_stolen_round
scoreboard players reset @a ff_heist_deaths_round
scoreboard players reset @a ff_heist_dinonog_drank_round
scoreboard players set @a ff_heist_deaths_baseline 0
scoreboard players reset @a ff_heist_thieves_killed_round
scoreboard players reset @a ff_heist_thaw_fx
scoreboard players reset @a ff_heist_paint_fx
scoreboard players reset @a ff_heist_guard_sneak_ticks
scoreboard players reset @a ff_heist_guard_unsneak_ticks
scoreboard players reset @a ff_heist_loot_security_ticks
scoreboard players reset @a ff_heist_loot_security_hold
scoreboard players reset @a ff_heist_loot_security_phase
scoreboard players reset @a ff_heist_loot_security_recent
scoreboard players set @a ff_heist_loot_security_ui 0
tag @a remove ff_heist_loot_security_active
scoreboard players set @a ff_trap_input_delay 0
scoreboard players reset @a ff_trap_selected
scoreboard players reset @a ff_trap_pending_ticks
scoreboard players reset @a ff_trap_glow_phase
scoreboard players reset @a ff_trap_glow_timer
scoreboard players reset @a ff_trap_glow_cooldown
scoreboard players reset @a ff_trap_freeze_phase
scoreboard players reset @a ff_trap_freeze_timer
scoreboard players reset @a ff_trap_freeze_cooldown
scoreboard players reset @a ff_trap_antigravity_phase
scoreboard players reset @a ff_trap_antigravity_timer
scoreboard players reset @a ff_trap_antigravity_cooldown
scoreboard players reset @a ff_trap_jelly_phase
scoreboard players reset @a ff_trap_jelly_timer
scoreboard players reset @a ff_trap_jelly_cooldown
scoreboard players reset @a ff_trap_explosive_phase
scoreboard players reset @a ff_trap_explosive_timer
scoreboard players reset @a ff_trap_explosive_cooldown
scoreboard players set $heist_regen_lock_timer ff_heist 0
scoreboard players set $timer_frozen ff_day 0
tag @a remove ff_ice_cannon_shooter
tag @a remove ff_heist_guard_sneak_glowing
tag @a remove ff_ice_frozen
item modify entity @a fossil_frights:player/filtered/fishing_rod fossil_frights:items/fishing_rod/enable
execute as @a[tag=ff_pteranodon_jump_reduced] run function fossil_frights:game/heists/jump_boost/restore
execute as @a run function fossil_frights:items/heists/ice_cannon/overlay_hide
execute as @a run function fossil_frights:game/heists/paint_fx/clear
tag @a remove ff_heist_stat_winner
tag @a remove ff_heist_capture_credit_recipient
tag @e[type=minecraft:item] remove ff_heist_capture_credit_known
tag @a remove ff_heist_stat_participant
tag @a remove ff_heist_stat_thief
tag @a remove ff_heist_stat_guard
execute unless score $heist_duel_swap ff_game_state matches 1 as @a[predicate=fossil_frights:player/team/thief] run function fossil_frights:player/set_team/lobby
scoreboard players set $heist_mode_active ff_game_state 0
scoreboard players set $duel_mode_active ff_game_state 0
scoreboard players set $heist_round_active ff_game_state 0
scoreboard players set $heist_duel_round ff_game_state 0
scoreboard players set $heist_admin_bypass_team_check ff_game_state 0
scoreboard players set $heist_capture_disabled ff_game_state 0
scoreboard players set $heist_button_lock ff_game_state 0
scoreboard players set $heist_players_ready ff_game_state 0
scoreboard players set $heist_thieves_ready ff_game_state 0
scoreboard players set $heist_ready_click_at ff_button_unpress_timestamp -20
scoreboard players set $heist_loot ff_heist 0
function fossil_frights:game/heists/challenge/reset
scoreboard players set $heist_timer ff_heist 0
scoreboard players set $heist_elapsed_offset ff_heist 0
scoreboard players set $heist_query_now ff_heist 0
scoreboard players set $heist_wait_ticks ff_heist 0
scoreboard players set $heist_wait_queue_present ff_heist 0
scoreboard players set $heist_seconds_left ff_heist 0
scoreboard players set $heist_minutes ff_heist 0
scoreboard players set $heist_seconds ff_heist 0
scoreboard players set $heist_sec_tens ff_heist 0
scoreboard players set $heist_sec_ones ff_heist 0
scoreboard players set $heist_elapsed ff_heist 0
scoreboard players set $heist_guard_coin_stage ff_heist 0
scoreboard players set $heist_guard_coin_delay ff_heist 0
scoreboard players set $heist_guard_coin_pending ff_heist 0
scoreboard players reset $loot ff_heist_sidebar
scoreboard players reset * ff_heist_reveal
function fossil_frights:key/lock/setup
execute unless score $heist_duel_swap ff_game_state matches 1 run function fossil_frights:game/heists/waiting_text/hide
setblock 0 109 55 minecraft:air strict
data modify entity @e[limit=1,type=minecraft:item_display,tag=fh_thief_info_book] view_range set value 0
