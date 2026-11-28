execute unless score #velociraptor ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_velociraptor] run data modify entity @s view_range set value 0
execute unless score #velociraptor ff_display_visible matches 0 run function fossil_frights:display/velociraptor/clear_collision
scoreboard players set #velociraptor ff_display_visible 0
