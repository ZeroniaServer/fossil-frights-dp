scoreboard players set #hazard_cursor ff_hazard_rng 0
scoreboard players set #hazard_done ff_hazard_rng 0
scoreboard players set #hazard_pick ff_hazard_rng 0

scoreboard players set #hazards_available ff_dummy 0
execute unless predicate fossil_frights:game_state/hazard_active/lights run scoreboard players add #hazards_available ff_dummy 1
execute unless predicate fossil_frights:game_state/hazard_active/lava run scoreboard players add #hazards_available ff_dummy 1
execute unless predicate fossil_frights:game_state/hazard_active/floods run scoreboard players add #hazards_available ff_dummy 1
execute unless predicate fossil_frights:game_state/hazard_active/security run scoreboard players add #hazards_available ff_dummy 1
execute unless predicate fossil_frights:game_state/hazard_active/curse run scoreboard players add #hazards_available ff_dummy 1
execute if score #hazards_available ff_dummy matches 0 run return 0
execute store result score #hazard_pick ff_hazard_rng run compute default integer {type:"minecraft:uniform",min:1,max:{type:"minecraft:score",target:{type:"minecraft:fixed",name:"#hazards_available"},score:"ff_dummy"}}

execute unless predicate fossil_frights:game_state/hazard_active/lights run scoreboard players add #hazard_cursor ff_hazard_rng 1
execute unless predicate fossil_frights:game_state/hazard_active/lights if score #hazard_cursor ff_hazard_rng = #hazard_pick ff_hazard_rng if score #hazard_done ff_hazard_rng matches 0 run function fossil_frights:hazard/start/select_lights

execute unless predicate fossil_frights:game_state/hazard_active/lava run scoreboard players add #hazard_cursor ff_hazard_rng 1
execute unless predicate fossil_frights:game_state/hazard_active/lava if score #hazard_cursor ff_hazard_rng = #hazard_pick ff_hazard_rng if score #hazard_done ff_hazard_rng matches 0 run function fossil_frights:hazard/start/select_lava

execute unless predicate fossil_frights:game_state/hazard_active/floods run scoreboard players add #hazard_cursor ff_hazard_rng 1
execute unless predicate fossil_frights:game_state/hazard_active/floods if score #hazard_cursor ff_hazard_rng = #hazard_pick ff_hazard_rng if score #hazard_done ff_hazard_rng matches 0 run function fossil_frights:hazard/start/select_floods

execute unless predicate fossil_frights:game_state/hazard_active/security run scoreboard players add #hazard_cursor ff_hazard_rng 1
execute unless predicate fossil_frights:game_state/hazard_active/security if score #hazard_cursor ff_hazard_rng = #hazard_pick ff_hazard_rng if score #hazard_done ff_hazard_rng matches 0 run function fossil_frights:hazard/start/select_security

execute unless predicate fossil_frights:game_state/hazard_active/curse run scoreboard players add #hazard_cursor ff_hazard_rng 1
execute unless predicate fossil_frights:game_state/hazard_active/curse if score #hazard_cursor ff_hazard_rng = #hazard_pick ff_hazard_rng if score #hazard_done ff_hazard_rng matches 0 run function fossil_frights:hazard/start/select_curse
