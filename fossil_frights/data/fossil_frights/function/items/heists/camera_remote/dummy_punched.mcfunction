advancement revoke @s only fossil_frights:camera_remote_dummy/punch
execute if predicate fossil_frights:player/team/guard run return run execute at @s as @e[type=mannequin,tag=ff_camera_remote_dummy,distance=..4,sort=nearest,limit=1] run data modify entity @s Health set value 20.0f
tag @s add ff_heist_camera_punch
function fossil_frights:game/heists/punch/guard
tag @s remove ff_heist_camera_punch
execute at @s as @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy,distance=..4,sort=nearest,limit=1] run function fossil_frights:items/heists/camera_remote/dummy_punched_source
