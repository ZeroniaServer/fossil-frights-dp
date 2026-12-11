execute unless score $heist_round_active ff_game_state matches 1 run return 0
function fossil_frights:game/heists/waiting_text/hide
function fossil_frights:game/heists/release_thieves
function fossil_frights:game/heists/detonator/explode
function fossil_frights:items/heists/trap/balance/compute
function fossil_frights:frights/dinonog/compute_drain
execute as @a[predicate=fossil_frights:player/team/guard] run function fossil_frights:items/heists/trap/round_start_release
execute unless predicate fossil_frights:game_state/duel_mode_active run bossbar set fossil_frights:bossbar name [{translate:"ff.heists.bossbar",font:"fossil_frights:small_caps",color:"gold",with:[{text:"10:00",font:"minecraft:default"}]}]
execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 1 run bossbar set fossil_frights:bossbar name [{translate:"ff.duel.bossbar_one",font:"fossil_frights:small_caps",color:"gold",with:[{text:"10:00",font:"minecraft:default"}]}]
execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 2 run bossbar set fossil_frights:bossbar name [{translate:"ff.duel.bossbar_two",font:"fossil_frights:small_caps",color:"gold",with:[{text:"10:00",font:"minecraft:default"}]}]
bossbar set fossil_frights:bossbar visible true
bossbar set fossil_frights:bossbar color white
bossbar set fossil_frights:bossbar style progress
bossbar set fossil_frights:bossbar max 12000
bossbar set fossil_frights:bossbar value 0
bossbar set fossil_frights:hazards visible true
bossbar set fossil_frights:hazards color blue
bossbar set fossil_frights:hazards style progress
bossbar set fossil_frights:hazards max 1
bossbar set fossil_frights:hazards value 1
function fossil_frights:game/bossbar/speedrun/setup
function fossil_frights:game/bossbar/update_hazards
time of minecraft:overworld resume
time set 13000
scoreboard players set $time_anim_active ff_day 0
scoreboard players set $timer_frozen ff_day 0
execute if score $heist_stopwatch_active ff_heist matches 0 store success score $heist_stopwatch_active ff_heist run stopwatch create fossil_frights:heist_round
function fossil_frights:game/heists/timer/update_display
function fossil_frights:messages/heists/started
