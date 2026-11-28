execute unless score $loot_gold_shark ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_gold_shark_click]
execute if score $loot_gold_shark ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_gold_shark_click,limit=1] run function fossil_frights:game/heists/loot/heavy/spawn/gold_shark
execute if score $loot_gold_shark ff_heist_loot_state matches 0..1 run function fossil_frights:display/gold_shark/show
execute if score $loot_gold_shark ff_heist_loot_state matches 2..3 run function fossil_frights:display/gold_shark/hide
