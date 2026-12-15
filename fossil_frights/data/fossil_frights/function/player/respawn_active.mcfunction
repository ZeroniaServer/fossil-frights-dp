function fossil_frights:player/protection_disable
effect clear @s minecraft:absorption
effect clear @s minecraft:health_boost
effect give @s minecraft:slowness 12 2 true
effect give @s minecraft:blindness 4 1 true
function fossil_frights:items/key/refresh_inventory
execute unless predicate fossil_frights:player/inventory/property/key run loot give @s loot fossil_frights:items/key/frights_key
execute unless items entity @s armor.head * run function fossil_frights:player/equip_security_hat
