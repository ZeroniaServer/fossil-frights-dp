execute unless score #t_rex_skull ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_t_rex_skull] run data modify entity @s view_range set value 1
execute unless score #t_rex_skull ff_display_visible matches 1 run function fossil_frights:display/t_rex_skull/place_collision
scoreboard players set #t_rex_skull ff_display_visible 1
