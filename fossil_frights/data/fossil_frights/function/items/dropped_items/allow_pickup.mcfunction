execute if score @s ff_dropped_item_pickup_blocked_until_timestamp matches -2147483648..2147483647 if predicate {type:"int_value_check",value:"fossil_frights:gametime",test:{min:{type:"minecraft:score",target:"this",score:"ff_dropped_item_pickup_blocked_until_timestamp"}}} run scoreboard players reset @s ff_dropped_item_pickup_blocked_until_timestamp

scoreboard players set $is_near_someone ff_dummy 0
execute unless score @s ff_dropped_item_pickup_blocked_until_timestamp matches -2147483648..2147483647 positioned ~-1.25 ~-0.499999 ~-1.25 store success score $is_near_someone ff_dummy as @a[dx=1.5,dy=0.249998,dz=1.5,predicate=fossil_frights:player/can_pick_up_items] run tag @s add ff_item_entity_pickup.target_candidate

execute unless score @s ff_dropped_item_pickup_blocked_until_timestamp matches -2147483648..2147483647 if score @s ff_dropped_item_guard_pickup_blocked_until_timestamp matches -2147483648..2147483647 if predicate {type:"int_value_check",value:"fossil_frights:gametime",test:{min:{type:"minecraft:score",target:"this",score:"ff_dropped_item_guard_pickup_blocked_until_timestamp"}}} run scoreboard players reset @s ff_dropped_item_guard_pickup_blocked_until_timestamp
execute unless score @s ff_dropped_item_pickup_blocked_until_timestamp matches -2147483648..2147483647 if score @s ff_dropped_item_guard_pickup_blocked_until_timestamp matches -2147483648..2147483647 run tag @a[tag=ff_item_entity_pickup.target_candidate,predicate=fossil_frights:player/team/guard] remove ff_item_entity_pickup.target_candidate

execute if score $is_near_someone ff_dummy matches 0 if entity @s[tag=ff_item_entity_pickup.was_near_someone] run data modify entity @s Owner set value [I;0,0,0,0]
execute if score $is_near_someone ff_dummy matches 0 run return run tag @s remove ff_item_entity_pickup.was_near_someone

# blocks in the way
execute align xz if block ~-1 ~ ~ #fossil_frights:is_full_cube if block ~ ~ ~-1 #fossil_frights:is_full_cube positioned ~-10 ~-5 ~-10 run tag @a[dx=9,dy=9,dz=9,tag=ff_item_entity_pickup.target_candidate] remove ff_item_entity_pickup.target_candidate
execute align xz if block ~-1 ~ ~ #fossil_frights:is_full_cube if block ~ ~ ~1 #fossil_frights:is_full_cube positioned ~-10 ~-5 ~1 run tag @a[dx=9,dy=9,dz=9,tag=ff_item_entity_pickup.target_candidate] remove ff_item_entity_pickup.target_candidate
execute align xz if block ~1 ~ ~ #fossil_frights:is_full_cube if block ~ ~ ~-1 #fossil_frights:is_full_cube positioned ~1 ~-5 ~-10 run tag @a[dx=9,dy=9,dz=9,tag=ff_item_entity_pickup.target_candidate] remove ff_item_entity_pickup.target_candidate
execute align xz if block ~1 ~ ~ #fossil_frights:is_full_cube if block ~ ~ ~1 #fossil_frights:is_full_cube positioned ~1 ~-5 ~1 run tag @a[dx=9,dy=9,dz=9,tag=ff_item_entity_pickup.target_candidate] remove ff_item_entity_pickup.target_candidate

execute align xz if block ~ ~ ~-1 crimson_shelf[facing=north] positioned ~-5 ~-5 ~-10 run tag @a[dx=9,dy=9,dz=9,tag=ff_item_entity_pickup.target_candidate] remove ff_item_entity_pickup.target_candidate
execute align xz if block ~-1 ~ ~ crimson_shelf[facing=west] positioned ~-10 ~-5 ~-5 run tag @a[dx=9,dy=9,dz=9,tag=ff_item_entity_pickup.target_candidate] remove ff_item_entity_pickup.target_candidate
execute align xz if block ~1 ~ ~ crimson_shelf[facing=east] positioned ~1 ~-5 ~-5 run tag @a[dx=9,dy=9,dz=9,tag=ff_item_entity_pickup.target_candidate] remove ff_item_entity_pickup.target_candidate
execute align xz if block ~ ~ ~1 crimson_shelf[facing=south] positioned ~-5 ~-5 ~1 run tag @a[dx=9,dy=9,dz=9,tag=ff_item_entity_pickup.target_candidate] remove ff_item_entity_pickup.target_candidate

execute align xz if block ~-1 ~ ~ #fossil_frights:fences_bars_and_panes[north=true,south=true] positioned ~-0.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~ ~ ~-1 align xz if block ~-1 ~ ~ #fossil_frights:fences_bars_and_panes[south=true] positioned ~-0.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~ ~ ~1 align xz if block ~-1 ~ ~ #fossil_frights:fences_bars_and_panes[north=true] positioned ~-0.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~0.5 ~ ~ align xz if block ~-1 ~ ~ #fossil_frights:fences_bars_and_panes[north=true,south=true] positioned ~-0.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~0.5 ~ ~-1 align xz if block ~-1 ~ ~ #fossil_frights:fences_bars_and_panes[south=true] positioned ~-0.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~0.5 ~ ~1 align xz if block ~-1 ~ ~ #fossil_frights:fences_bars_and_panes[north=true] positioned ~-0.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute align xz if block ~1 ~ ~ #fossil_frights:fences_bars_and_panes[north=true,south=true] positioned ~-8.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~ ~ ~-1 align xz if block ~1 ~ ~ #fossil_frights:fences_bars_and_panes[south=true] positioned ~-8.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~ ~ ~1 align xz if block ~1 ~ ~ #fossil_frights:fences_bars_and_panes[north=true] positioned ~-8.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~-0.5 ~ ~ align xz if block ~1 ~ ~ #fossil_frights:fences_bars_and_panes[north=true,south=true] positioned ~-8.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~-0.5 ~ ~-1 align xz if block ~1 ~ ~ #fossil_frights:fences_bars_and_panes[south=true] positioned ~-8.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~-0.5 ~ ~1 align xz if block ~1 ~ ~ #fossil_frights:fences_bars_and_panes[north=true] positioned ~-8.5 ~-5 ~-5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute align xz if block ~ ~ ~-1 #fossil_frights:fences_bars_and_panes[east=true,west=true] positioned ~-5 ~-5 ~-0.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~-1 ~ ~ align xz if block ~ ~ ~-1 #fossil_frights:fences_bars_and_panes[east=true] positioned ~-5 ~-5 ~-0.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~1 ~ ~ align xz if block ~ ~ ~-1 #fossil_frights:fences_bars_and_panes[west=true] positioned ~-5 ~-5 ~-0.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~ ~ ~0.5 align xz if block ~ ~ ~-1 #fossil_frights:fences_bars_and_panes[east=true,west=true] positioned ~-5 ~-5 ~-0.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~-1 ~ ~0.5 align xz if block ~ ~ ~-1 #fossil_frights:fences_bars_and_panes[east=true] positioned ~-5 ~-5 ~-0.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~1 ~ ~0.5 align xz if block ~ ~ ~-1 #fossil_frights:fences_bars_and_panes[west=true] positioned ~-5 ~-5 ~-0.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute align xz if block ~ ~ ~1 #fossil_frights:fences_bars_and_panes[east=true,west=true] positioned ~-5 ~-5 ~-8.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~-1 ~ ~ align xz if block ~ ~ ~1 #fossil_frights:fences_bars_and_panes[east=true] positioned ~-5 ~-5 ~-8.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~1 ~ ~ align xz if block ~ ~ ~1 #fossil_frights:fences_bars_and_panes[west=true] positioned ~-5 ~-5 ~-8.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~ ~ ~-0.5 align xz if block ~ ~ ~1 #fossil_frights:fences_bars_and_panes[east=true,west=true] positioned ~-5 ~-5 ~-8.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~-1 ~ ~-0.5 align xz if block ~ ~ ~1 #fossil_frights:fences_bars_and_panes[east=true] positioned ~-5 ~-5 ~-8.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate
execute positioned ~1 ~ ~-0.5 align xz if block ~ ~ ~1 #fossil_frights:fences_bars_and_panes[west=true] positioned ~-5 ~-5 ~-8.5 as @a[x=0,tag=ff_item_entity_pickup.target_candidate] unless entity @s[dx=9,dy=9,dz=9] run tag @s remove ff_item_entity_pickup.target_candidate

execute unless entity @a[limit=1,x=0,tag=ff_item_entity_pickup.target_candidate] run scoreboard players set $is_near_someone ff_dummy 0
execute if score $is_near_someone ff_dummy matches 0 if entity @s[tag=ff_item_entity_pickup.was_near_someone] run data modify entity @s Owner set value [I;0,0,0,0]
execute if score $is_near_someone ff_dummy matches 0 run return run tag @s remove ff_item_entity_pickup.was_near_someone

# pickup
tag @p[distance=0..,tag=ff_item_entity_pickup.target_candidate] add ff_item_entity_pickup.target
tag @a remove ff_item_entity_pickup.target_candidate

execute store success score #owner_changed ff_dummy run data modify entity @s Owner set from entity @a[limit=1,tag=ff_item_entity_pickup.target] UUID
execute if score #owner_changed ff_dummy matches 1 if predicate fossil_frights:game_state/heist_mode_active if items entity @s contents *[custom_data~{ff_heist_rules:{refresh_on_pickup:{}}}] run function fossil_frights:items/dropped_items/refresh_on_pickup/replace with entity @s Item.components.minecraft:custom_data.ff_heist_rules.refresh_on_pickup
execute if score #owner_changed ff_dummy matches 1 if items entity @s contents *[custom_data~{ff_bunny_slippers:{}}] run function fossil_frights:items/dropped_items/refresh_on_pickup/update_bunny_slippers_color

execute store success score #owner_is_invisible ff_dummy if entity @a[limit=1,tag=ff_item_entity_pickup.target,tag=ff_invisibility_fx]
execute if score #owner_is_invisible ff_dummy matches 0 run item modify entity @s contents fossil_frights:game/heists/set_invisible/off
execute if score #owner_is_invisible ff_dummy matches 1 run item modify entity @s contents fossil_frights:game/heists/set_invisible/on

tag @a remove ff_item_entity_pickup.target
tag @s add ff_item_entity_pickup.was_near_someone
