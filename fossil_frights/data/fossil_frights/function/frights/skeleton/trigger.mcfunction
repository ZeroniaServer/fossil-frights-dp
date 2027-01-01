scoreboard players set #skeleton_fright_triggered ff_global 1

particle minecraft:poof 25 93.9 11 0.35 0.6 0.35 0.03 18 force
particle minecraft:campfire_cosy_smoke 25 94.0 11 0.25 0.5 0.25 0.02 10 force
playsound minecraft:entity.skeleton.ambient master @a 25 93 11 2 0.6
playsound minecraft:entity.wither_skeleton.ambient master @a 25 93 11 1.5 0.8


tag @a[limit=1,tag=ff_fright_target_skeleton,gamemode=!spectator] add ff_skeleton_fright_jump_target
execute unless entity @a[limit=1,tag=ff_skeleton_fright_jump_target,gamemode=!spectator] positioned 26.1 93.5 11.5 run tag @p[gamemode=!spectator] add ff_skeleton_fright_jump_target

data modify storage fossil_frights:skeleton_fright entity_data set value {Tags:["ff_skeleton_fright"],PersistenceRequired:true,Rotation:[90,0],equipment:{},Health:1,attributes:[{id:"minecraft:max_health",base:1},{id:"minecraft:movement_speed",base:0.3125},{id:"minecraft:attack_damage",base:0}]}
execute as @a[limit=1,tag=ff_skeleton_fright_jump_target] positioned as @s rotated as @s positioned ^ ^1 ^2 facing 26.1 93.5 11.5 facing ^ ^ ^-1 positioned 0.0 0.0 0.0 positioned ^ ^0.1 ^0.6 summon minecraft:marker run function fossil_frights:frights/skeleton/get_motion

execute positioned 26.1 93.5 11.5 run function fossil_frights:frights/skeleton/summon_macro with storage fossil_frights:skeleton_fright {}
data remove storage fossil_frights:skeleton_fright entity_data

tag @a[tag=ff_skeleton_fright_jump_target] remove ff_skeleton_fright_jump_target
