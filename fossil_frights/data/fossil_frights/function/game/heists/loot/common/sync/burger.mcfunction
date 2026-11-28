execute unless score $loot_burger ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_burger_click]
execute if score $loot_burger ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_burger_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/burger
execute if score $loot_burger ff_heist_loot_state matches 0..1 run function fossil_frights:display/burger/show
execute if score $loot_burger ff_heist_loot_state matches 2..3 run function fossil_frights:display/burger/hide
