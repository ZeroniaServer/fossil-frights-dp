execute unless score #biplane ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_biplane] run data modify entity @s view_range set value 0
execute unless score #biplane ff_display_visible matches 0 as @e[limit=1,type=minecraft:text_display,tag=fh_biplane] run data modify entity @s view_range set value 0
scoreboard players set #biplane ff_display_visible 0
