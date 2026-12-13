execute unless score #poster_tube ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_poster] run data modify entity @s view_range set value 1
execute unless score #poster_tube ff_display_visible matches 1 run function fossil_frights:display/poster_tube/place_collision
scoreboard players set #poster_tube ff_display_visible 1
