execute unless score #crab ff_display_visible matches 0 as @e[limit=2,type=minecraft:item_display,tag=fh_crab] run data modify entity @s view_range set value 0
scoreboard players set #crab ff_display_visible 0
