execute as @a[gamemode=!spectator,tag=ff_using_carrot_cake_on_a_stick_model] unless entity @s[predicate=fossil_frights:entity/is_riding_pig,predicate=fossil_frights:player/inventory/carrot_cake] run item modify entity @s fossil_frights:player/filtered/carrot_cake fossil_frights:items/carrot_cake/set_model/carrot_cake
execute as @a[gamemode=!spectator,tag=ff_using_carrot_cake_on_a_stick_model] unless entity @s[predicate=fossil_frights:entity/is_riding_pig,predicate=fossil_frights:player/inventory/carrot_cake] run tag @s remove ff_using_carrot_cake_on_a_stick_model

execute if entity @a[limit=1,gamemode=!spectator,tag=ff_using_carrot_cake_on_a_stick_model] run schedule function fossil_frights:items/carrot_cake/stopped_riding 1t
