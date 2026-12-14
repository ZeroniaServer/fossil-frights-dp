# Stop if already in final step for the target state
execute if score #front_door.state ff_global matches 0 if score #front_door.step ff_global matches 0 run return 0
execute if score #front_door.state ff_global matches 1 if score #front_door.step ff_global = #front_door.max_step ff_global run return 0

# Check for delay
execute if score #front_door.delay ff_global matches ..0 run scoreboard players reset #front_door.delay ff_global
execute if score #front_door.delay ff_global matches 1.. run scoreboard players remove #front_door.delay ff_global 1
execute if score #front_door.delay ff_global matches 0.. run return run schedule function fossil_frights:animations/front_door/tick 1t

# Check for step change
scoreboard players operation #previous_step ff_dummy = #front_door.step ff_global
execute if score #front_door.state ff_global matches 0 if score #front_door.step ff_global matches ..-1 run scoreboard players set #front_door.step ff_global 0
execute if score #front_door.state ff_global matches 0 if score #front_door.step ff_global matches 1.. run scoreboard players remove #front_door.step ff_global 1
execute if score #front_door.state ff_global matches 1 if score #front_door.step ff_global < #front_door.max_step ff_global run scoreboard players add #front_door.step ff_global 1
execute if score #front_door.state ff_global matches 1 if score #front_door.step ff_global > #front_door.max_step ff_global run scoreboard players operation #front_door.step ff_global = #front_door.max_step ff_global
execute if score #previous_step ff_dummy = #front_door.step ff_global run return 0

# Update door angles
data modify storage fossil_frights:front_door angle set compute default float fossil_frights:front_door/compute_angle
data modify storage fossil_frights:front_door left_door_angle set compute default float {type:"minecraft:add",inputs:[90,{type:"minecraft:storage",storage:"fossil_frights:front_door",path:"angle"}]}
data modify storage fossil_frights:front_door right_door_angle set compute default float {type:"minecraft:sub",left:-90,right:{type:"minecraft:storage",storage:"fossil_frights:front_door",path:"angle"}}
function fossil_frights:animations/front_door/rotate_doors with storage fossil_frights:front_door {}

# Effects for first/final step
execute if score #front_door.step ff_global matches 0 run function fossil_frights:animations/front_door/effects/poof_close_dust
execute if score #front_door.step ff_global matches 0 run function fossil_frights:animations/front_door/effects/place_light_occluding_blocks
execute if score #previous_step ff_dummy matches 0 run function fossil_frights:animations/front_door/effects/clear_light_occluding_blocks

execute if score #front_door.step ff_global = #front_door.max_step ff_global as @e[type=player,gamemode=!spectator,predicate=fossil_frights:location/front_door_suffocation_region] run function fossil_frights:animations/front_door/effects/slam_player_behind_door
execute if score #front_door.step ff_global = #front_door.max_step ff_global run function fossil_frights:animations/front_door/effects/place_fully_open_collision
execute if score #previous_step ff_dummy = #front_door.max_step ff_global run function fossil_frights:animations/front_door/effects/clear_fully_open_collision

# Continue
schedule function fossil_frights:animations/front_door/tick 1t
