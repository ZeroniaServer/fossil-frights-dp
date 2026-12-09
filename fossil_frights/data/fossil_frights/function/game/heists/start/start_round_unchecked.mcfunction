execute if score $victory_complete ff_game_state matches 1 run return 0
scoreboard players set $heist_round_active ff_game_state 1
scoreboard players add $heist_duel_round ff_game_state 1
scoreboard players set $heist_guard_count ff_heist 0
scoreboard players set $heist_thief_count ff_heist 0
scoreboard players set #dinonog_max ff_dinonog 7200
scoreboard players set #dinonog_bar ff_dinonog 7200
scoreboard players set #dinonog_drain ff_dinonog 0
scoreboard players set #dinonog_display ff_dinonog 7200
scoreboard players set #dinonog_last_frame ff_dinonog -1
scoreboard players set #dinonog_bar ff_evilnog 0
scoreboard players set #dinonog_evil_state ff_evilnog 0
scoreboard players set #meganog_cooldown_seconds ff_meganog 30
function fossil_frights:messages/bossbar/game_starting
bossbar add fossil_frights:hazards [{"text":""}]
bossbar set fossil_frights:hazards players @a
bossbar set fossil_frights:hazards visible true
bossbar set fossil_frights:hazards color blue
bossbar set fossil_frights:hazards style progress
bossbar set fossil_frights:hazards max 1
bossbar set fossil_frights:hazards value 1
bossbar add fossil_frights:dinonog {text:"\ue700",font:"fossil_frights:dinonog_meter/meter",color:"#7c7c08",shadow_color:[0,0,0,0]}
bossbar set fossil_frights:dinonog color blue
bossbar set fossil_frights:dinonog max 7200
bossbar set fossil_frights:dinonog players @a
bossbar set fossil_frights:dinonog visible true
function fossil_frights:frights/dinonog/update
execute as @a[predicate=fossil_frights:player/team/guard] at @s run function fossil_frights:game/rejoin/state/register
execute as @a[predicate=fossil_frights:player/team/thief] at @s run function fossil_frights:game/rejoin/state/register
function fossil_frights:game/start_room/settings/board/refresh
scoreboard players set $heist_capture_disabled ff_game_state 0
function fossil_frights:animations/dinocoin/vending_machine/setup
scoreboard players set $heist_wait_ticks ff_heist 0
scoreboard players set $heist_wait_queue_present ff_heist 0
scoreboard players set $heist_timer ff_heist 12000
scoreboard players set $heist_elapsed_offset ff_heist 0
scoreboard players set $heist_stopwatch_active ff_heist 0
stopwatch remove fossil_frights:heist_round
scoreboard players set $heist_loot ff_heist 0
scoreboard players set #heist_loot_display ff_heist 0
scoreboard players reset #heist_loot_display.from ff_heist
scoreboard players reset #heist_loot_display.to ff_heist
scoreboard players reset #heist_loot_display.speed ff_heist
scoreboard players set $heist_elapsed ff_heist 0
scoreboard players set #heist_guard_pity ff_heist 0
scoreboard players set $heist_guard_coin_stage ff_heist 0
scoreboard players set $heist_guard_coin_delay ff_heist 0
scoreboard players set $heist_guard_coin_pending ff_heist 0
scoreboard players set $security_by_loot ff_heist 0
scoreboard players set $rare_heavy_exact ff_heist 0
scoreboard players set $rare_heavy_exact_prev ff_heist 0
scoreboard players set $reopen_grace ff_heist 0
scoreboard players set $timer_frozen ff_day 1
scoreboard players set $heist_compass_available ff_compass 0
scoreboard players set $heist_compass_available_prev ff_compass -1
scoreboard players set $heist_compass_available_hash ff_compass 0
scoreboard players set $heist_compass_available_hash_prev ff_compass -1
scoreboard players set $heist_compass_counting ff_compass 0

# todo: add round check before resettings these
scoreboard players set $heist_loot_index ff_heist_loot_memory 1
scoreboard players set $heist_loot_1 ff_heist_loot_memory 0
scoreboard players set $heist_loot_2 ff_heist_loot_memory 0
scoreboard players set $heist_loot_3 ff_heist_loot_memory 0
scoreboard players set $heist_loot_4 ff_heist_loot_memory 0
scoreboard players set $heist_loot_5 ff_heist_loot_memory 0
scoreboard players set $heist_loot_6 ff_heist_loot_memory 0
scoreboard players set $heist_loot_7 ff_heist_loot_memory 0
scoreboard players set $heist_loot_8 ff_heist_loot_memory 0
scoreboard players set $heist_loot_9 ff_heist_loot_memory 0
scoreboard players set $heist_loot_10 ff_heist_loot_memory 0
scoreboard players set $heist_loot_11 ff_heist_loot_memory 0
scoreboard players set $heist_loot_scissors_loc ff_heist_loot_memory 0

schedule clear fossil_frights:game/heists/start_reveal/next
schedule clear fossil_frights:game/heists/start_reveal/goodluck
schedule clear fossil_frights:game/heists/start_reveal/go
scoreboard objectives setdisplay sidebar
scoreboard players reset $loot ff_heist_sidebar
scoreboard players reset @a ff_heist_loot_captured_round
scoreboard players reset @a ff_heist_keyed_loot_captured_round
scoreboard players reset @a ff_heist_keys_stolen_round
scoreboard players reset @a ff_heist_deaths_round
scoreboard players reset @a ff_heist_dinonog_drank_round
tag @a remove ff_heist_stat_participant
tag @a remove ff_heist_stat_thief
tag @a remove ff_heist_stat_guard
tag @a[predicate=fossil_frights:player/team/guard] add ff_heist_stat_participant
tag @a[predicate=fossil_frights:player/team/guard] add ff_heist_stat_guard
tag @a[predicate=fossil_frights:player/team/thief] add ff_heist_stat_participant
tag @a[predicate=fossil_frights:player/team/thief] add ff_heist_stat_thief
execute as @a[predicate=fossil_frights:player/team/guard] run scoreboard players operation @s ff_heist_deaths_baseline = @s ff_deaths
execute as @a[predicate=fossil_frights:player/team/thief] run scoreboard players operation @s ff_heist_deaths_baseline = @s ff_deaths
scoreboard players reset @a ff_heist_thieves_killed_round
tag @a remove ff_heist_stat_winner
tag @a remove ff_heist_capture_credit_recipient
tag @e[type=minecraft:item] remove ff_heist_capture_credit_known
scoreboard players set @a ff_barytender_streak 0
scoreboard players set #heist_guard_key_serial ff_heist_key_serial 0
execute as @a[predicate=fossil_frights:player/team/guard] run function fossil_frights:game/heists/key/assign_id
execute as @a[predicate=fossil_frights:player/team/guard] run function fossil_frights:game/heists/loadout/guard
execute as @a[predicate=fossil_frights:player/team/guard] at @s run spawnpoint @s 20 70 20
scoreboard players set @a[predicate=fossil_frights:player/team/thief] ff_heist_stolen_keys 0
scoreboard players set @a[predicate=fossil_frights:player/team/thief] ff_heist_invisipunches 0
execute as @a[predicate=fossil_frights:player/team/thief] run function fossil_frights:game/heists/loadout/thief
execute as @a[predicate=fossil_frights:player/team/thief] at @s run spawnpoint @s -1 109 55
function fossil_frights:game/heists/close_release_doors
function fossil_frights:game/heists/items/generate_loot
execute if score $heist_challenge_all ff_heist matches 1 run function fossil_frights:game/heists/challenge/apply_all
function fossil_frights:game/heists/loot/header
function fossil_frights:game/heists/start_reveal/capture_order
function fossil_frights:game/heists/start_reveal/hide_all
scoreboard objectives setdisplay sidebar ff_heist_sidebar
function fossil_frights:game/heists/waiting_text/refresh
function fossil_frights:game/start_room/locked_door/show
function fossil_frights:game/heists/capture_point/show
function fossil_frights:animations/front_door/close
function fossil_frights:join/join_pads/clear
function fossil_frights:join/join_pads/setup
scoreboard players set $heist_reveal_slot ff_heist 50
schedule function fossil_frights:game/heists/start_reveal/next 20t replace
