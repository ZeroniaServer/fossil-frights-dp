execute unless score $loot_gingerbread_man ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_gingerbread_man_click]
execute if score $loot_gingerbread_man ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_gingerbread_man_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/gingerbread_man
execute if score $loot_gingerbread_man ff_heist_loot_state matches 0..1 as @e[tag=fh_gingerbread_man] run data modify entity @s view_range set value 1
execute if score $loot_gingerbread_man ff_heist_loot_state matches 2..3 as @e[tag=fh_gingerbread_man] run data modify entity @s view_range set value 0
