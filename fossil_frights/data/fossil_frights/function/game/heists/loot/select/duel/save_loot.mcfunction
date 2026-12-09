execute if score $heist_loot_index ff_heist_loot_memory matches 11 run return 0
scoreboard players add $heist_loot_index ff_heist_loot_memory 1

$scoreboard players operation $heist_loot_$(index) ff_heist_loot_memory = $heist_roll ff_heist