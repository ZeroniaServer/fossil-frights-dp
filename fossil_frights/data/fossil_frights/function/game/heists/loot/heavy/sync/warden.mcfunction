execute unless score $loot_warden ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_warden_click]
execute if score $loot_warden ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_warden_click,limit=1] run function fossil_frights:game/heists/loot/heavy/spawn/warden
execute if score $loot_warden ff_heist_loot_state matches 0..1 as @e[tag=fh_warden] run data modify entity @s view_range set value 1
execute if score $loot_warden ff_heist_loot_state matches 0..1 run function fossil_frights:game/heists/loot/heavy/warden/place_collision
execute if score $loot_warden ff_heist_loot_state matches 2..3 as @e[tag=fh_warden] run data modify entity @s view_range set value 0
execute if score $loot_warden ff_heist_loot_state matches 2..3 run function fossil_frights:game/heists/loot/heavy/warden/clear_collision
