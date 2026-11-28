execute unless score #ancient_scripture ff_display_visible matches 0 as @e[limit=6,type=minecraft:item_display,tag=fh_ancient_scriptures] run data modify entity @s view_range set value 0
scoreboard players set #ancient_scripture ff_display_visible 0
