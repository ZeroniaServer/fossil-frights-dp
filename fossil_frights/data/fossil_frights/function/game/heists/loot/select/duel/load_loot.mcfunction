execute if score $heist_loot_index ff_heist_loot_memory matches ..0 run return 0
execute if score $heist_loot_index ff_heist_loot_memory matches 12.. run return 0

$scoreboard players operation $heist_roll ff_heist = $heist_loot_$(index) ff_heist_loot_memory
tellraw @a {score:{name:"$heist_roll",objective:"ff_heist"}}

execute if score $heist_loot_index ff_heist_loot_memory matches 1..5 run function fossil_frights:game/heists/loot/select/common/random
execute if score $heist_loot_index ff_heist_loot_memory matches 6..7 run function fossil_frights:game/heists/loot/select/duel/basement_pick
execute if score $heist_loot_index ff_heist_loot_memory matches 8..9 run function fossil_frights:game/heists/loot/select/duel/non_basement_pick
execute if score $heist_loot_index ff_heist_loot_memory matches 10 run function fossil_frights:game/heists/loot/select/rare/random
execute if score $heist_loot_index ff_heist_loot_memory matches 11 run function fossil_frights:game/heists/loot/select/heavy/random

scoreboard players add $heist_loot_index ff_heist_loot_memory 1
execute store result storage fossil_frights:heist_loot index int 1 run scoreboard players get $heist_loot_index ff_heist_loot_memory

execute unless score $heist_loot_index ff_heist_loot_memory matches 12 run function fossil_frights:game/heists/loot/select/duel/load_loot with storage fossil_frights:heist_loot