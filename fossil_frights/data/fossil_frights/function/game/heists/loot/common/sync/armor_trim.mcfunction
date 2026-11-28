execute unless score $loot_armor_trim ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_armor_trim_click]
execute if score $loot_armor_trim ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_armor_trim_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/armor_trim
execute if score $loot_armor_trim ff_heist_loot_state matches 0..1 run function fossil_frights:display/armor_trim/show
execute if score $loot_armor_trim ff_heist_loot_state matches 2..3 run function fossil_frights:display/armor_trim/hide
