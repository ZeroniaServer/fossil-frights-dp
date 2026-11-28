execute unless score $loot_giant_acorn ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_giant_acorn_click]
execute if score $loot_giant_acorn ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_giant_acorn_click,limit=1] run function fossil_frights:game/heists/loot/heavy/spawn/giant_acorn
execute if score $loot_giant_acorn ff_heist_loot_state matches 0..1 run function fossil_frights:display/giant_acorn/show
execute if score $loot_giant_acorn ff_heist_loot_state matches 2..3 run function fossil_frights:display/giant_acorn/hide
