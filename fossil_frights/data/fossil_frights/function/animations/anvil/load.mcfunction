function fossil_frights:animations/anvil/process/stop
execute as @e[type=minecraft:item_display,tag=ff_anvil_outline] run data modify entity @s view_range set value 0
