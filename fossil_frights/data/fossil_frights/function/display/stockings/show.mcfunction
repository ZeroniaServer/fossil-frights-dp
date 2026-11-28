execute unless score #stockings ff_display_visible matches 1 as @e[limit=4,type=minecraft:item_display,tag=fh_stockings] run data modify entity @s view_range set value 1
scoreboard players set #stockings ff_display_visible 1
