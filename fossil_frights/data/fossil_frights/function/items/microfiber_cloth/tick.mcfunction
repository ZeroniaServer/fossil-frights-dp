execute as @a[gamemode=!spectator] if items entity @s weapon.* *[custom_data~{itemID:"microfiber_cloth"}] at @s run function fossil_frights:items/microfiber_cloth/hover_check

execute if items entity @a[gamemode=!spectator] weapon.* *[custom_data~{itemID:"microfiber_cloth"}] run return run schedule function fossil_frights:items/microfiber_cloth/tick 1t

execute as @e[type=minecraft:item_display,tag=ff_dna_hover] run function fossil_frights:items/microfiber_cloth/clear_hover
tag @e[type=minecraft:item_display,tag=ff_dna_hover] remove ff_dna_hover
