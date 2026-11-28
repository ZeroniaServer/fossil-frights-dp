kill @e[type=minecraft:shulker,tag=fh_treasure_chest_collidebox]
execute as @e[tag=fh_treasure_chest] run data modify entity @s view_range set value 1
setblock -2 82 66 minecraft:bubble_column[drag=false]
execute as @e[tag=fh_warden] run data modify entity @s view_range set value 1
function fossil_frights:game/heists/loot/heavy/warden/place_collision
execute as @e[tag=fh_crab] run data modify entity @s view_range set value 1
execute as @e[tag=fh_t_rex_skull] run data modify entity @s view_range set value 1
function fossil_frights:game/heists/loot/heavy/t_rex_skull/place_collision
execute as @e[tag=fh_raptor_skull] run data modify entity @s view_range set value 1
execute as @e[tag=fh_biplane] run data modify entity @s view_range set value 1
execute as @e[tag=fh_vault] run data modify entity @s view_range set value 1
execute as @e[tag=fh_velociraptor] run data modify entity @s view_range set value 1
function fossil_frights:game/heists/loot/heavy/velociraptor_statue/place_collision
