execute unless score #ghast_plushie ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_ghast_plushie] run data modify entity @s view_range set value 0
scoreboard players set #ghast_plushie ff_display_visible 0
