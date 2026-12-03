advancement revoke @s only fossil_frights:items/ice_sculpture_salt/use

# Only run on initial click if held down
execute store success score #was_using ff_dummy if score @s ff_ice_sculpture_salt_use matches 1..
scoreboard players set @s ff_ice_sculpture_salt_use 2
schedule function fossil_frights:items/ice_sculpture_salt/continuous_use_tick 1t append
execute if score #was_using ff_dummy matches 1 run return 0

# Particles
execute positioned 0.0 0.0 0.0 positioned ^ ^ ^1 summon minecraft:marker run function fossil_frights:items/ice_sculpture_salt/create_particle
execute anchored eyes positioned ^ ^-0.3 ^0.3 run function fossil_frights:items/ice_sculpture_salt/create_particle_macro with storage fossil_frights:ice_sculpture_salt {}

# Search for ice sculpture
scoreboard players set #salt_used ff_dummy 0
execute if score #salt_used ff_dummy matches 0 anchored eyes positioned ^ ^ ^1 positioned ~-0.5 ~-1 ~-0.5 if entity @e[limit=1,dx=0,dy=1,dz=0,type=minecraft:sulfur_cube,tag=ff_ice_sculpture_driver] run scoreboard players set #salt_used ff_dummy 1
execute if score #salt_used ff_dummy matches 0 anchored eyes positioned ^ ^ ^2 positioned ~-0.5 ~-1 ~-0.5 if entity @e[limit=1,dx=0,dy=1,dz=0,type=minecraft:sulfur_cube,tag=ff_ice_sculpture_driver] run scoreboard players set #salt_used ff_dummy 1
execute if score #salt_used ff_dummy matches 1 run function fossil_frights:tasks/hard/ice_sculpture/use_salt

# Swing hand & use item if ice sculpture was melted
execute store success score #mainhand ff_dummy if items entity @s weapon.mainhand *[custom_data~{itemID:"ice_sculpture_salt"}]
execute if score #mainhand ff_dummy matches 1 run swing @s mainhand
execute if score #mainhand ff_dummy matches 1 if score #salt_used ff_dummy matches 1 run item modify entity @s weapon.mainhand fossil_frights:deduct_1
execute if score #mainhand ff_dummy matches 0 run swing @s offhand
execute if score #mainhand ff_dummy matches 0 if score #salt_used ff_dummy matches 1 run item modify entity @s weapon.offhand fossil_frights:deduct_1
