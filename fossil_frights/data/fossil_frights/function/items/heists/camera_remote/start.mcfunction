function fossil_frights:items/heists/camera_remote/kill_owned
data remove storage fossil_frights:forced_spectate return
data remove storage fossil_frights:forced_spectate mannequin
execute store result storage fossil_frights:forced_spectate mannequin.u0 int 1 run scoreboard players get @s ff_active_uuid_0
execute store result storage fossil_frights:forced_spectate mannequin.u1 int 1 run scoreboard players get @s ff_active_uuid_1
execute store result storage fossil_frights:forced_spectate mannequin.u2 int 1 run scoreboard players get @s ff_active_uuid_2
execute store result storage fossil_frights:forced_spectate mannequin.u3 int 1 run scoreboard players get @s ff_active_uuid_3
data modify storage fossil_frights:forced_spectate mannequin.rotation set from entity @s Rotation
function fossil_frights:player/util/write_username {to:"storage fossil_frights:forced_spectate mannequin.name"}
function fossil_frights:cameras/save_return_position
execute at @s run function fossil_frights:items/heists/camera_remote/spawn_dummy_macro with storage fossil_frights:forced_spectate mannequin
loot replace entity @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] armor.head loot fossil_frights:items/security_guard_hat
loot replace entity @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] armor.feet loot fossil_frights:items/heists/guard_boots
loot replace entity @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] weapon.mainhand loot fossil_frights:items/heists/camera_remote
execute as @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] run function fossil_frights:util/protect_mannequin
execute as @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] store result score @s ff_camera_remote_health_prev run data get entity @s Health 100
scoreboard players operation @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] ff_active_uuid_0 = @s ff_active_uuid_0
scoreboard players operation @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] ff_active_uuid_1 = @s ff_active_uuid_1
scoreboard players operation @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] ff_active_uuid_2 = @s ff_active_uuid_2
scoreboard players operation @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] ff_active_uuid_3 = @s ff_active_uuid_3
tag @e[type=minecraft:mannequin,tag=ff_camera_remote_dummy_new,sort=nearest,limit=1] remove ff_camera_remote_dummy_new
tag @s add ff_forced_spectate
tag @s add ff_camera_remote_active
gamemode spectator @s
function fossil_frights:cameras/apply_posteffect
team join ff_security_camera @e[type=item_display,tag=ff_security_camera_model]

execute store result score @s ff_security_camera run scoreboard players get @n[type=item_display,tag=ff_security_camera_model] ff_security_camera
execute at @s run function fossil_frights:items/heists/camera_remote/get_camera_region

scoreboard players set @s ff_security_camera_nav 0
scoreboard players set @s ff_security_camera_heist 0
function fossil_frights:cameras/select_camera
function fossil_frights:cameras/show_nav
function fossil_frights:cameras/update_camera_models
function fossil_frights:cameras/lights_disabled/update
execute at @s run playsound fossil_frights:camera.open master @s ~ ~ ~ 1 1
