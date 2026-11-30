tag @s add ff_dropped_item_checked

## Do nothing for items spawned from the `/give` command
execute if data entity @s {Age:5999s} run return 0

## Cancel throw (and do something)
execute if items entity @s contents *[custom_data~{itemID:"infinileaf"}] on origin if predicate fossil_frights:player/is_playing_ant_fight run tag @s add ff_dropped_infinileaf
execute if items entity @s contents *[custom_data~{itemID:"infinileaf"}] run return run kill @s

execute if predicate fossil_frights:game_state/heist_mode_active if items entity @s contents *[custom_data~{ff_heist_rules:{is_loot:true}}|custom_data~{ff_heist_rules:{prevent_drop_from_guards:true}}] if function fossil_frights:items/dropped_items/check_guard_thrower run return run function fossil_frights:items/dropped_items/return_item
execute if items entity @s contents *[custom_data~{ff_heist_trap:true}] if function fossil_frights:items/dropped_items/check_thrower run execute on origin run function fossil_frights:items/heists/trap/left_click
execute if items entity @s contents *[custom_data~{ff_heist_trap:true}] if function fossil_frights:items/dropped_items/check_thrower run return run function fossil_frights:items/dropped_items/return_item
execute if items entity @s contents *[custom_data~{ff_prevent_drop:true}] if function fossil_frights:items/dropped_items/check_thrower run return run function fossil_frights:items/dropped_items/return_item

## Allow throw
# Item despawning 
# - In Heists Mode, despawn all thrown items after 20 seconds (unless they have `ff_heist_rules.prevent_ground_despawn` set to true)
# - In any game mode, ladybugs inherit the despawn timer based on their `ff_lady_bug.age` value.
# - Everything else does not despawn
scoreboard players set #despawns ff_dummy 0
execute if predicate fossil_frights:game_state/heist_mode_active unless items entity @s contents *[custom_data~{ff_heist_rules:{prevent_ground_despawn:true}}] run scoreboard players set #despawns ff_dummy 1
execute if items entity @s contents *[custom_data~{itemID:"lady_bug"}] run scoreboard players set #despawns ff_dummy 1
execute if entity @s[tag=ff_anvil.display] run scoreboard players set #despawns ff_dummy 0

data modify entity @s Age set value -32768
execute if score #despawns ff_dummy matches 1 run function fossil_frights:items/dropped_items/despawn_timer/init

# Heist items
execute if predicate fossil_frights:game_state/heist_mode_active if items entity @s contents *[custom_data~{ff_heist_rules:{is_loot:true}}] run tag @s add ff_dropped_item_is_capturable_heist_loot
execute if predicate fossil_frights:game_state/heist_mode_active unless items entity @s contents *[custom_data~{ff_heist_rules:{prevent_ground_despawn:true}}] unless entity @s[tag=ff_anvil.display] run function fossil_frights:game/heists/loot/capture/credit/snapshot_owner

# Prevent pickup from non-playing players
execute if dimension minecraft:overworld run data modify entity @s Owner set value [I;0,0,0,0]

# Add thief pickup priority
execute store result score #pickup_delay ff_dummy run data get entity @s PickupDelay
execute store result score @s ff_dropped_item_pickup_blocked_until_timestamp run compute default integer {type:"minecraft:add",inputs:["fossil_frights:gametime",{type:"minecraft:score",target:{type:"minecraft:fixed",name:"#pickup_delay"},score:"ff_dummy"}]}
execute if predicate fossil_frights:game_state/heist_mode_active store result score @s ff_dropped_item_guard_pickup_blocked_until_timestamp run compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:score",target:"this",score:"ff_dropped_item_pickup_blocked_until_timestamp"},10]}

# Remove effects
item modify entity @s contents fossil_frights:game/heists/set_invisible/off
item modify entity @s contents fossil_frights:game/heists/set_paint/off
execute if items entity @s contents *[custom_data~{ff_hoverboard:{}}] run item modify entity @s contents fossil_frights:items/hoverboard/set_inactive
execute if items entity @s contents *[custom_data~{itemID:"fishing_rod"}] run item modify entity @s contents fossil_frights:items/fishing_rod/enable
execute if items entity @s contents *[custom_data~{itemID:"carrot_cake"}] run item modify entity @s contents fossil_frights:items/carrot_cake/set_model/carrot_cake
