execute unless score $loot_treasure_chest ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_treasure_chest_click]
execute if score $loot_treasure_chest ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_treasure_chest_click,limit=1] run function fossil_frights:game/heists/loot/heavy/spawn/treasure_chest
execute if score $loot_treasure_chest ff_heist_loot_state matches 0..1 run function fossil_frights:display/treasure_chest/show
execute if score $loot_treasure_chest ff_heist_loot_state matches 2..3 run function fossil_frights:display/treasure_chest/hide
