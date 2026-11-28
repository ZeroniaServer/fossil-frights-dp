execute unless score #velociraptor ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_velociraptor] run data modify entity @s view_range set value 1
execute unless score #velociraptor ff_display_visible matches 1 run function fossil_frights:display/velociraptor/place_collision
scoreboard players set #velociraptor ff_display_visible 1
