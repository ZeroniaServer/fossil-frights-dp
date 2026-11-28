execute unless score #crab ff_display_visible matches 1 as @e[limit=2,type=minecraft:item_display,tag=fh_crab] run data modify entity @s view_range set value 1
scoreboard players set #crab ff_display_visible 1
