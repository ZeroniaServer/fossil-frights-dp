scoreboard players add @s ff_heist_guard_sneak_ticks 1
scoreboard players reset @s ff_heist_guard_unsneak_ticks
execute if score @s ff_heist_guard_sneak_ticks matches 80..239 if predicate fossil_frights:game_state/duel_mode_active run effect give @s minecraft:glowing 2 0 true
execute if score @s ff_heist_guard_sneak_ticks matches 80..239 if predicate fossil_frights:game_state/duel_mode_active run tag @s add ff_heist_guard_sneak_glowing
execute if score @s ff_heist_guard_sneak_ticks matches 240.. run effect give @s minecraft:glowing 2 0 true
execute if score @s ff_heist_guard_sneak_ticks matches 240.. run tag @s add ff_heist_guard_sneak_glowing
