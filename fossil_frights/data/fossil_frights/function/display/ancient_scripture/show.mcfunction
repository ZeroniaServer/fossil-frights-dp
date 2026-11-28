execute unless score #ancient_scripture ff_display_visible matches 1 as @e[limit=6,type=minecraft:item_display,tag=fh_ancient_scriptures] run data modify entity @s view_range set value 1
scoreboard players set #ancient_scripture ff_display_visible 1
