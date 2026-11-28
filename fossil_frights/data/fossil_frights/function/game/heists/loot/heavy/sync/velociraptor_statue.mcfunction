execute unless score $loot_velociraptor_statue ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_velociraptor_statue_click]
execute if score $loot_velociraptor_statue ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_velociraptor_statue_click,limit=1] run function fossil_frights:game/heists/loot/heavy/spawn/velociraptor_statue
execute if score $loot_velociraptor_statue ff_heist_loot_state matches 0..1 run function fossil_frights:display/velociraptor/show
execute if score $loot_velociraptor_statue ff_heist_loot_state matches 2..3 run function fossil_frights:display/velociraptor/hide
