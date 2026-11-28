execute unless score #mammoth_tusk ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_mammoth_tusk] run data modify entity @s view_range set value 1
scoreboard players set #mammoth_tusk ff_display_visible 1
