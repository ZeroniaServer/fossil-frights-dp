# Get driver speed
execute on passengers on origin run data modify storage fossil_frights:bookshelf_creature head_bobble_speed set compute default float fossil_frights:bookshelf_creature/head_bobble_speed

# Teleport body to the driver
execute on vehicle run tag @s[type=minecraft:strider,tag=ff_bookshelf_creature.body] add ff_bookshelf_creature.root
execute on passengers on origin if entity @s[tag=ff_bookshelf_creature.driver] positioned as @s rotated as @s run tp @e[limit=1,tag=ff_bookshelf_creature.root] ~ ~ ~ ~ ~
execute on vehicle run tag @s remove ff_bookshelf_creature.root

# Rotate head to match the body
execute on vehicle rotated as @s on passengers run rotate @s ~ 0

# Animate head
scoreboard players add @s ff_bookshelf_creature_movement 1
execute if data storage fossil_frights:bookshelf_creature {head_bobble_speed:0f} run scoreboard players set @s ff_bookshelf_creature_movement 0

data modify storage fossil_frights:bookshelf_creature entity_data set value {start_interpolation:0,interpolation_duration:1,transformation:{right_rotation:[0,0,0,1],scale:[1,1,1],left_rotation:{axis:[0,0,1],angle:0},translation:[0,-0.5,0]}}

data modify storage fossil_frights:bookshelf_creature entity_data.transformation.translation[0] set compute default float fossil_frights:bookshelf_creature/compute_x_translation
data modify storage fossil_frights:bookshelf_creature entity_data.transformation.translation[1] set compute default float fossil_frights:bookshelf_creature/compute_y_translation
data modify storage fossil_frights:bookshelf_creature entity_data.transformation.left_rotation.angle set compute default float fossil_frights:bookshelf_creature/compute_roll

data modify entity @s {} merge from storage fossil_frights:bookshelf_creature entity_data
