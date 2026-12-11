execute if predicate fossil_frights:game_state/duel_mode_active unless score $heist_duel_round ff_game_state matches 2 if entity @e[type=minecraft:item_display,tag=fh_scissors,tag=ff_heist_scissors_active,limit=1] run tag @e[type=minecraft:item_display,tag=fh_scissors,tag=ff_heist_scissors_restore] remove ff_heist_scissors_restore
execute if predicate fossil_frights:game_state/duel_mode_active unless score $heist_duel_round ff_game_state matches 2 run tag @e[type=minecraft:item_display,tag=fh_scissors,tag=ff_heist_scissors_active,limit=1] add ff_heist_scissors_restore
kill @e[type=minecraft:interaction,tag=ff_heist_loot_misplaced_scissors_click]
tag @e[type=minecraft:item_display,tag=fh_scissors] remove ff_heist_scissors_active
execute as @e[type=minecraft:item_display,tag=fh_scissors,tag=!ff_scissors_hidden] run function fossil_frights:game/heists/loot/rare/scissors/hide_display
function fossil_frights:game/heists/loot/rare/scissors/sticky_note/hide
