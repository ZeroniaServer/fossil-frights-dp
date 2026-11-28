execute unless score #popcorn ff_display_visible matches 0 as @e[limit=4,type=minecraft:item_display,tag=fh_popcorn] run data modify entity @s view_range set value 0
scoreboard players set #popcorn ff_display_visible 0
