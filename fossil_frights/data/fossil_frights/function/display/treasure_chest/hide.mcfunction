execute unless score #treasure_chest ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_treasure_chest] run data modify entity @s view_range set value 0
execute unless score #treasure_chest ff_display_visible matches 0 run function fossil_frights:display/treasure_chest/clear_collision
scoreboard players set #treasure_chest ff_display_visible 0
