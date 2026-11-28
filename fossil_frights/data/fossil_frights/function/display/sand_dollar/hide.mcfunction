execute unless score #sand_dollar ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_sand_dollar] run data modify entity @s view_range set value 0
scoreboard players set #sand_dollar ff_display_visible 0
