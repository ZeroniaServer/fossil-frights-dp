setblock -2 82 66 minecraft:water strict

execute as @e[type=minecraft:shulker,tag=fh_treasure_chest_collidebox] run function fossil_frights:util/entity/kill_discretely
