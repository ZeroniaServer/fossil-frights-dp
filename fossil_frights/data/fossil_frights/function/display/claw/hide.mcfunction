execute unless score #claw ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_claw] run data modify entity @s view_range set value 0
execute unless score #claw ff_display_visible matches 0 run function fossil_frights:display/claw/clear_collision
execute unless score #claw ff_display_visible matches 0 run tp @e[type=minecraft:item_display,tag=ff_clawed_present,limit=1] -1.3125 69.0 28.5
scoreboard players set #claw ff_display_visible 0
