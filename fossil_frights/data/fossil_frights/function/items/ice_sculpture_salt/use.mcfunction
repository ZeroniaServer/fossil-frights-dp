advancement revoke @s only fossil_frights:items/ice_sculpture_salt/use

scoreboard players set #salt_used ff_dummy 0
execute if score #salt_used ff_dummy matches 0 anchored eyes positioned ^ ^ ^1 positioned ~-0.5 ~-1 ~-0.5 if entity @e[limit=1,dx=0,dy=1,dz=0,type=minecraft:sulfur_cube,tag=ff_ice_sculpture_driver] run scoreboard players set #salt_used ff_dummy 1
execute if score #salt_used ff_dummy matches 0 anchored eyes positioned ^ ^ ^2 positioned ~-0.5 ~-1 ~-0.5 if entity @e[limit=1,dx=0,dy=1,dz=0,type=minecraft:sulfur_cube,tag=ff_ice_sculpture_driver] run scoreboard players set #salt_used ff_dummy 1
execute if score #salt_used ff_dummy matches 0 run return 0

execute anchored eyes rotated ~ 0 run particle minecraft:item{item:{id:"minecraft:stone",components:{"minecraft:item_model":"fossil_frights:items/frights/hard_items/ice_sculpture_salt"}}} ^ ^-0.5 ^0.3 0.01 0.01 0.01 0.05 4
function fossil_frights:tasks/hard/ice_sculpture/use_salt

execute store success score #mainhand ff_dummy if items entity @s weapon.mainhand *[custom_data~{itemID:"ice_sculpture_salt"}]
execute if score #mainhand ff_dummy matches 1 run swing @s mainhand
execute if score #mainhand ff_dummy matches 1 run item modify entity @s weapon.mainhand fossil_frights:deduct_1
execute if score #mainhand ff_dummy matches 0 run swing @s offhand
execute if score #mainhand ff_dummy matches 0 run item modify entity @s weapon.offhand fossil_frights:deduct_1
