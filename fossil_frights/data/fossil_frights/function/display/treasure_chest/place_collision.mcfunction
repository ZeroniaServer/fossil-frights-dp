setblock -2 82 66 minecraft:bubble_column[drag=false] strict

execute as @e[type=minecraft:shulker,tag=fh_treasure_chest_collidebox] run function fossil_frights:util/entity/kill_discretely
summon minecraft:shulker -2 81 66 {Tags:["fh_treasure_chest_collidebox"],Invulnerable:true,NoAI:true,Color:6,active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:false},{id:"minecraft:resistance",amplifier:4,duration:-1,show_particles:false}],attributes:[{id:"minecraft:scale",base:2}]}
