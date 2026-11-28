execute unless score $loot_chocolate_cake ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_chocolate_cake_click]
execute if score $loot_chocolate_cake ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_chocolate_cake_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/chocolate_cake
execute if score $loot_chocolate_cake ff_heist_loot_state matches 0..1 run function fossil_frights:display/chocolate_cake/show
execute if score $loot_chocolate_cake ff_heist_loot_state matches 2..3 run function fossil_frights:display/chocolate_cake/hide
