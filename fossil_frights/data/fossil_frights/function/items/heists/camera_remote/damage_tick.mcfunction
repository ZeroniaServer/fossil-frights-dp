execute as @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy] store result score @s ff_camera_remote_health run data get entity @s Health 100
# Healing the dummy back to full should be fine since it is killed even if it takes a slither of damage
execute as @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy] if score @s ff_camera_remote_health < @s ff_camera_remote_health_prev on attacker if predicate fossil_frights:player/team/guard run return run execute at @s as @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy,distance=..4,sort=nearest,limit=1] run data modify entity @s Health set value 1000.0f
execute as @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy] if score @s ff_camera_remote_health < @s ff_camera_remote_health_prev run function fossil_frights:items/heists/camera_remote/dummy_punched_source
execute as @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy] run scoreboard players operation @s ff_camera_remote_health_prev = @s ff_camera_remote_health
