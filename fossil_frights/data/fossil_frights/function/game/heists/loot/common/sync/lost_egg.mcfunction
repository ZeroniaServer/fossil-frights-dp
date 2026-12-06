execute unless score $loot_lost_egg ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_lost_egg_click]
execute if score $loot_lost_egg ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_lost_egg_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/lost_egg
execute if score $loot_lost_egg ff_heist_loot_state matches 1 run return run function fossil_frights:display/lost_egg/hide
execute if score $loot_lost_egg ff_heist_loot_state matches 0..3 run function fossil_frights:display/lost_egg/hide
