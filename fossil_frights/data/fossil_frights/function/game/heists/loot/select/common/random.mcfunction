execute if score $heist_roll ff_heist matches 1 run function fossil_frights:game/heists/loot/select/common/poster_tube
execute if score $heist_roll ff_heist matches 2 run function fossil_frights:game/heists/loot/select/common/ghast_plushie
execute if score $heist_roll ff_heist matches 3 run function fossil_frights:game/heists/loot/select/common/piglin_head
execute if score $heist_roll ff_heist matches 4 run function fossil_frights:game/heists/loot/select/common/popcorn
execute if score $heist_roll ff_heist matches 5 run function fossil_frights:game/heists/loot/select/common/lollipop
execute if score $heist_roll ff_heist matches 6 run function fossil_frights:game/heists/loot/select/common/fishing_rod
execute if score $heist_roll ff_heist matches 7 run function fossil_frights:game/heists/loot/select/common/burger
execute if score $heist_roll ff_heist matches 8 run function fossil_frights:game/heists/loot/select/common/chocolate_cake
execute if score $heist_roll ff_heist matches 9 run function fossil_frights:game/heists/loot/select/common/ancient_scripture
execute if score $heist_roll ff_heist matches 10 run function fossil_frights:game/heists/loot/select/common/chondrite
execute if score $heist_roll ff_heist matches 11 run function fossil_frights:game/heists/loot/select/common/sand_dollar
execute if score $heist_roll ff_heist matches 12 run function fossil_frights:game/heists/loot/select/common/fossilized_trilobite
execute if score $heist_roll ff_heist matches 13 run function fossil_frights:game/heists/loot/select/common/golden_sword
execute if score $heist_roll ff_heist matches 14 run function fossil_frights:game/heists/loot/select/common/ancient_portal_core
execute if score $heist_roll ff_heist matches 15 run function fossil_frights:game/heists/loot/select/common/spyglass
execute if score $heist_roll ff_heist matches 16 run function fossil_frights:game/heists/loot/select/common/diamond
execute if score $heist_roll ff_heist matches 17 run function fossil_frights:game/heists/loot/select/common/gingerbread_man
execute if score $heist_roll ff_heist matches 18 run function fossil_frights:game/heists/loot/select/common/stockings
execute if score $heist_roll ff_heist matches 19 run function fossil_frights:game/heists/loot/select/common/pearl
execute if score $heist_roll ff_heist matches 20 run function fossil_frights:game/heists/loot/select/common/lost_egg
execute if score $heist_roll ff_heist matches 21 run function fossil_frights:game/heists/loot/select/common/armor_trim
execute if score $heist_roll ff_heist matches 22 run function fossil_frights:game/heists/loot/select/common/penguin_eggs
execute if score $heist_roll ff_heist matches 23 run function fossil_frights:game/heists/loot/select/common/claw

execute if score $heist_duel_round ff_game_state matches 2 run return 0
execute unless score $heist_loot_select_success ff_heist_loot_state matches 1 run return 0
execute if predicate fossil_frights:game_state/duel_mode_active store result storage fossil_frights:heist_loot index int 1 run scoreboard players get $heist_loot_index ff_heist_loot_memory
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/duel/save_loot with storage fossil_frights:heist_loot
scoreboard players set $heist_loot_select_success ff_heist_loot_state 0
