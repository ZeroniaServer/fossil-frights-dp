execute unless score $loot_penguin_eggs ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_penguin_eggs_click]
execute if score $loot_penguin_eggs ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_penguin_eggs_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/penguin_eggs
execute if score $loot_penguin_eggs ff_heist_loot_state matches 0..1 run function fossil_frights:display/penguin_eggs/show
execute if score $loot_penguin_eggs ff_heist_loot_state matches 2..3 run function fossil_frights:display/penguin_eggs/hide
