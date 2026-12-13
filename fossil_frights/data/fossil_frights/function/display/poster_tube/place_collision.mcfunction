setblock -21 81 14 minecraft:pink_stained_glass_pane[east=true,west=true] strict

tag @e[x=-21.0,y=80.0,z=13.5625,type=minecraft:player,gamemode=!spectator,dx=0,dy=1,dz=0] add ff_poster_tube_display_push
execute as @a[tag=ff_poster_tube_display_push] at @s run tp @s ~ 82.00 ~
execute as @a[tag=ff_poster_tube_display_push] run damage @s 0.001 minecraft:mob_attack by @e[limit=1,type=minecraft:item_display,tag=fh_poster]
tag @a[tag=ff_poster_tube_display_push] remove ff_poster_tube_display_push
