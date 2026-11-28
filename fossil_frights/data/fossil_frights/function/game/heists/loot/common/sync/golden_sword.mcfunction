execute unless score $loot_golden_sword ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_golden_sword_click]
execute if score $loot_golden_sword ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_golden_sword_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/golden_sword
execute if score $loot_golden_sword ff_heist_loot_state matches 0..1 run function fossil_frights:display/golden_sword/show
execute if score $loot_golden_sword ff_heist_loot_state matches 2..3 run function fossil_frights:display/golden_sword/hide
