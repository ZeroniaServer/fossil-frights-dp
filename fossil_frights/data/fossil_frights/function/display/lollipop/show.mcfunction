execute unless score #lollipop ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_lollipop] run data modify entity @s view_range set value 1
scoreboard players set #lollipop ff_display_visible 1
