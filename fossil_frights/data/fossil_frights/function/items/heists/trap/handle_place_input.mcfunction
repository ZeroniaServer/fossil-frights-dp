execute if entity @s[tag=ff_trap_place_pending] run return 0
execute at @s if predicate fossil_frights:location/room/other/thief_vents run return run function fossil_frights:player/actionbar/show/generic/trap/in_vents
execute unless function fossil_frights:items/heists/trap/common/can_place_selected run return 0
execute if score @s ff_trap_selected matches ..0 if score @s ff_trap_glow_phase matches 1.. run return run function fossil_frights:items/heists/trap/on_cooldown
execute if score @s ff_trap_selected matches 1 if score @s ff_trap_freeze_phase matches 1.. run return run function fossil_frights:items/heists/trap/on_cooldown
execute if score @s ff_trap_selected matches 2 if score @s ff_trap_antigravity_phase matches 1.. run return run function fossil_frights:items/heists/trap/on_cooldown
execute if score @s ff_trap_selected matches 3 if score @s ff_trap_jelly_phase matches 1.. run return run function fossil_frights:items/heists/trap/on_cooldown
execute if score @s ff_trap_selected matches 4.. if score @s ff_trap_explosive_phase matches 1.. run return run function fossil_frights:items/heists/trap/on_cooldown
tag @s remove ff_trap_placed
scoreboard players set #glowtrap_scan ff_dummy 11
execute anchored eyes positioned ^ ^ ^0.2 run function fossil_frights:items/heists/trap/common/raycast_step
execute if entity @s[tag=ff_trap_placed] run function fossil_frights:items/heists/trap/common/set_selected_phase_arming
execute if entity @s[tag=ff_trap_placed] run tag @s add ff_trap_restore_pending
tag @s remove ff_trap_placed
