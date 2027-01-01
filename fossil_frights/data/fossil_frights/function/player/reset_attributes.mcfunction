attribute @s minecraft:knockback_resistance modifier remove fossil_frights:temple_run_knockback_override
attribute @s minecraft:knockback_resistance modifier remove fossil_frights:player_protection
attribute @s minecraft:fall_damage_multiplier modifier remove fossil_frights:player_protection
function fossil_frights:player/reset_attribute_modifiers
function fossil_frights:items/heists/ice_cannon/remove_owned_display
function fossil_frights:items/heists/ice_cannon/overlay_hide
tag @s remove ff_ice_frozen
item modify entity @s fossil_frights:player/filtered/fishing_rod fossil_frights:items/fishing_rod/enable
tag @s remove ff_ice_frozen_overlay
tag @s remove ff_ice_freeze_owner
