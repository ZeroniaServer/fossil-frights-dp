execute unless score #warden ff_display_visible matches 1 as @e[limit=2,type=minecraft:item_display,tag=fh_warden] run data modify entity @s view_range set value 1
execute unless score #warden ff_display_visible matches 1 run function fossil_frights:display/warden/place_collision
scoreboard players set #warden ff_display_visible 1
