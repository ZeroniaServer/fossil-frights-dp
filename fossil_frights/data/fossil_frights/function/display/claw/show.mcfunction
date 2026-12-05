execute unless score #claw ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_claw] run data modify entity @s view_range set value 1
execute unless score #claw ff_display_visible matches 1 run function fossil_frights:display/claw/place_collision
execute unless score #claw ff_display_visible matches 1 run tp @e[type=minecraft:item_display,tag=ff_clawed_present,limit=1] -1.3125 72.75 28.5
scoreboard players set #claw ff_display_visible 1
