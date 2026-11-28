execute unless score #ancient_portal_core ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_ancient_portal_core] run data modify entity @s view_range set value 1
scoreboard players set #ancient_portal_core ff_display_visible 1
