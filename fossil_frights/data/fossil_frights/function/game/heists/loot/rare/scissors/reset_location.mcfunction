kill @e[type=minecraft:interaction,tag=ff_heist_loot_misplaced_scissors_click]
execute if predicate fossil_frights:game_state/duel_mode_active unless score $heist_duel_round ff_heist matches 2 run tag @e[type=item_display,tag=ff_heist_scissors_active,limit=1] add ff_heist_duel_scissor_restore
tag @e[type=minecraft:item_display,tag=fh_scissors] remove ff_heist_scissors_active
execute as @e[type=minecraft:item_display,tag=fh_scissors] run data modify entity @s view_range set value 0
function fossil_frights:game/heists/loot/rare/scissors/sticky_note/hide
