execute unless score #warden ff_display_visible matches 0 as @e[limit=2,type=minecraft:item_display,tag=fh_warden] run data modify entity @s view_range set value 0
execute unless score #warden ff_display_visible matches 0 run function fossil_frights:display/warden/clear_collision
scoreboard players set #warden ff_display_visible 0
