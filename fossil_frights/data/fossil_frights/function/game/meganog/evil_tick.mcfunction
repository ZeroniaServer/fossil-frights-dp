execute unless predicate fossil_frights:game_state/game_running run return 0
execute unless predicate fossil_frights:game_state/heist_mode_active run return 0
execute unless score $meganog_cooldown ff_evilnog matches 0 run return 0
execute in minecraft:overworld positioned 9.5 70.0 49.5 run function fossil_frights:game/meganog/evil_state
execute if score $meganog_evil ff_evilnog matches 1 in minecraft:overworld run particle minecraft:white_smoke 9.5 70.7 49.5 0.1 0.1 0.1 0 1 normal
schedule function fossil_frights:game/meganog/evil_tick 5t replace
