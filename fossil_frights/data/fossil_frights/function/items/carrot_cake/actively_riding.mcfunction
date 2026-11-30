execute as @a[gamemode=!spectator,tag=ff_using_carrot_cake_on_a_stick_model] unless entity @s[predicate=fossil_frights:entity/is_riding_pig,predicate=fossil_frights:player/inventory/carrot_cake] run function fossil_frights:items/carrot_cake/stopped_riding

execute if entity @a[limit=1,gamemode=!spectator,tag=ff_using_carrot_cake_on_a_stick_model] run return run schedule function fossil_frights:items/carrot_cake/actively_riding 1t
attribute @e[limit=1,type=minecraft:pig,tag=ff_pig_wrangler_pig.idle] minecraft:movement_speed base set 0
