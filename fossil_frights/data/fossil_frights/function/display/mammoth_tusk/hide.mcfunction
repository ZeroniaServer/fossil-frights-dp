execute unless score #mammoth_tusk ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_mammoth_tusk] run data modify entity @s view_range set value 0
scoreboard players set #mammoth_tusk ff_display_visible 0
