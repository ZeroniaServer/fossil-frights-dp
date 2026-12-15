scoreboard players remove @a[scores={ff_key_cooldown=1..}] ff_key_cooldown 1

execute as @a[scores={ff_key_cooldown=1..}] run function fossil_frights:items/key/cooldown/show_cooldown_bar
execute as @a[scores={ff_key_cooldown=1..}] if predicate fossil_frights:player/inventory/property/key run function fossil_frights:items/key/refresh_inventory

execute as @a[scores={ff_key_cooldown=..0}] if predicate fossil_frights:player/inventory/property/key run function fossil_frights:items/key/refresh_inventory
scoreboard players reset @a[scores={ff_key_cooldown=..0}] ff_key_cooldown

execute if entity @a[limit=1,scores={ff_key_cooldown=1..}] run schedule function fossil_frights:items/key/cooldown/tick 1t
