execute if score #front_door.state ff_global matches 1 run return 0

scoreboard players set #front_door.state ff_global 1
execute if score #front_door.step ff_global = #front_door.max_step ff_global run scoreboard players set #front_door.delay ff_global 4
execute positioned 0.5 80.00 9.00 run playsound minecraft:entity.creaking.activate block @a[distance=..24] ~ ~ ~ 0.9 1.15
schedule function fossil_frights:animations/front_door/tick 1t
