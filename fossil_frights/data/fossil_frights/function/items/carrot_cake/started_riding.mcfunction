tag @a[gamemode=!spectator,predicate=fossil_frights:player/inventory/carrot_cake,predicate=fossil_frights:entity/is_riding_pig] add ff_using_carrot_cake_on_a_stick_model
execute as @a[gamemode=!spectator,tag=ff_using_carrot_cake_on_a_stick_model] run item modify entity @s fossil_frights:player/filtered/carrot_cake fossil_frights:items/carrot_cake/set_model/carrot_cake_on_a_stick

attribute @e[limit=1,type=minecraft:pig,tag=ff_pig_wrangler_pig.idle] minecraft:movement_speed base reset
schedule function fossil_frights:items/carrot_cake/actively_riding 1t append
