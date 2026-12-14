execute if score #front_door.state ff_global matches 0 run return 0

scoreboard players set #front_door.state ff_global 0
execute if score #front_door.step ff_global matches 0 run scoreboard players set #front_door.delay ff_global 4
execute positioned 0.5 80.00 9.00 run playsound fossil_frights:front_door_close block @a[distance=..24] ~ ~ ~ 1 1
schedule function fossil_frights:animations/front_door/tick 1t
