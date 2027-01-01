data modify storage fossil_frights:session player_data set value {}
data modify storage fossil_frights:session player_data.entity_data set from entity @s {}
data modify storage fossil_frights:session player_data.uuid set from storage fossil_frights:session player_data.entity_data.UUID
function fossil_frights:player/util/write_username {to:"storage fossil_frights:session player_data.name"}

execute unless function fossil_frights:player/session/start/new_player_data_entry run function fossil_frights:player/session/start/restore_scores

execute store result score @s ff_active_uuid_0 run data get storage fossil_frights:session player_data.uuid[0]
execute store result score @s ff_active_uuid_1 run data get storage fossil_frights:session player_data.uuid[1]
execute store result score @s ff_active_uuid_2 run data get storage fossil_frights:session player_data.uuid[2]
execute store result score @s ff_active_uuid_3 run data get storage fossil_frights:session player_data.uuid[3]

scoreboard players set @a ff_dead 1
scoreboard players reset @e[type=minecraft:player] ff_dead

execute positioned 0.5 0.5 16.5 summon minecraft:area_effect_cloud run function fossil_frights:player/session/tracker/init with storage fossil_frights:session player_data

function fossil_frights:player/session/start/update_leaderboards with storage fossil_frights:session player_data

data remove storage fossil_frights:session player_data
scoreboard players set @s ff_session_state -1

# Resolve team
team leave @s
execute if predicate fossil_frights:player/team/dev_mode run team join ff_dev_mode
execute if predicate fossil_frights:player/team/lobby run team join ff_lobby
execute if predicate fossil_frights:player/team/guard run team join ff_guard
execute if predicate fossil_frights:player/team/thief run team join ff_thief
execute if predicate fossil_frights:player/team/spectator run team join ff_spectator

# Clean up stale data
execute if score @s ff_trap_glow_phase matches 0 run scoreboard players reset @s ff_trap_glow_phase
execute if score @s ff_trap_glow_timer matches 0 run scoreboard players reset @s ff_trap_glow_timer
execute if score @s ff_trap_glow_cooldown matches 0 run scoreboard players reset @s ff_trap_glow_cooldown
execute if score @s ff_trap_freeze_phase matches 0 run scoreboard players reset @s ff_trap_freeze_phase
execute if score @s ff_trap_freeze_timer matches 0 run scoreboard players reset @s ff_trap_freeze_timer
execute if score @s ff_trap_freeze_cooldown matches 0 run scoreboard players reset @s ff_trap_freeze_cooldown
execute if score @s ff_trap_antigravity_phase matches 0 run scoreboard players reset @s ff_trap_antigravity_phase
execute if score @s ff_trap_antigravity_timer matches 0 run scoreboard players reset @s ff_trap_antigravity_timer
execute if score @s ff_trap_antigravity_cooldown matches 0 run scoreboard players reset @s ff_trap_antigravity_cooldown
execute if score @s ff_trap_jelly_phase matches 0 run scoreboard players reset @s ff_trap_jelly_phase
execute if score @s ff_trap_jelly_timer matches 0 run scoreboard players reset @s ff_trap_jelly_timer
execute if score @s ff_trap_jelly_cooldown matches 0 run scoreboard players reset @s ff_trap_jelly_cooldown
execute if score @s ff_trap_explosive_phase matches 0 run scoreboard players reset @s ff_trap_explosive_phase
execute if score @s ff_trap_explosive_timer matches 0 run scoreboard players reset @s ff_trap_explosive_timer
execute if score @s ff_trap_explosive_cooldown matches 0 run scoreboard players reset @s ff_trap_explosive_cooldown

tag @s remove ff_well_teleporting
attribute @s minecraft:below_name_distance modifier remove fossil_frights:ant_fight

advancement revoke @s from fossil_frights:detection_root

# Trigger items
function fossil_frights:items/carrot_cake/trigger_model_change_check
execute if score @s ff_key_cooldown matches 1.. run function fossil_frights:items/key/cooldown/trigger
clear @s *[custom_data~{itemID:"lady_bug"}]
