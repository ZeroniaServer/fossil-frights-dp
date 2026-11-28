execute unless score #golden_sword ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_golden_sword] run data modify entity @s view_range set value 0
scoreboard players set #golden_sword ff_display_visible 0
