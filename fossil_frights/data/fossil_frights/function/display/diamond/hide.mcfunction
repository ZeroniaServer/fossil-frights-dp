execute unless score #diamond ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_diamond] run data modify entity @s view_range set value 0
scoreboard players set #diamond ff_display_visible 0
