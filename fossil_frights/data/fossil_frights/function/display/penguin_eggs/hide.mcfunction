execute unless score #penguin_eggs ff_display_visible matches 0 as @e[limit=1,type=minecraft:block_display,tag=fh_penguin_eggs] run data modify entity @s view_range set value 0
scoreboard players set #penguin_eggs ff_display_visible 0
