execute unless score $loot_lollipop ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_lollipop_click]
execute if score $loot_lollipop ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_lollipop_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/lollipop
execute if score $loot_lollipop ff_heist_loot_state matches 0..1 run function fossil_frights:display/lollipop/show
execute if score $loot_lollipop ff_heist_loot_state matches 2..3 run function fossil_frights:display/lollipop/hide
