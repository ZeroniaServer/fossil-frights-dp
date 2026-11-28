execute unless score #pearl ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_pearl] run data modify entity @s view_range set value 0
scoreboard players set #pearl ff_display_visible 0
