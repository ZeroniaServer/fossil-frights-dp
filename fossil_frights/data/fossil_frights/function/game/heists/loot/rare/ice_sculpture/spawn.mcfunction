summon minecraft:sulfur_cube ~ ~ ~ {Tags:["ff_heist_ice_sculpture_driver"],equipment:{body:{id:"minecraft:deepslate_emerald_ore"},feet:{id:"minecraft:leather_boots",count:1}},Size:1,attributes:[{id:"minecraft:scale",base:0.85}],PersistenceRequired:true,active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0,show_particles:false}]}
execute as @e[type=minecraft:sulfur_cube,tag=ff_heist_ice_sculpture_driver] run attribute @s minecraft:friction_modifier base set 0.225
execute as @e[type=minecraft:sulfur_cube,tag=ff_heist_ice_sculpture_driver] run attribute @s minecraft:gravity base set 0.16
execute as @e[type=minecraft:sulfur_cube,tag=ff_heist_ice_sculpture_driver] run attribute @s minecraft:max_health base set 1024
execute as @e[type=minecraft:sulfur_cube,tag=ff_heist_ice_sculpture_driver] run data modify entity @s Health set value 1024.0f
execute as @e[type=minecraft:item_display,tag=ff_ice_sculpture,limit=1] unless predicate fossil_frights:entity/has_vehicle run ride @s mount @e[type=minecraft:sulfur_cube,tag=ff_heist_ice_sculpture_driver,limit=1]
schedule function fossil_frights:tasks/hard/ice_sculpture/ice_sculpture_driver_tick_schedule 1t append
