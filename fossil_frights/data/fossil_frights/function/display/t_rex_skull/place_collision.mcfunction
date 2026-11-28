setblock 2 94 58 minecraft:chorus_plant[down=true,up=true] strict
setblock 1 94 58 minecraft:chorus_plant[down=true,up=true] strict
setblock 1 95 58 minecraft:zombie_head strict
setblock 2 95 58 minecraft:zombie_head strict
setblock 1 94 57 minecraft:pink_stained_glass strict
setblock 2 94 57 minecraft:zombie_head strict
setblock 1 95 57 minecraft:zombie_head strict
setblock 0 94 57 minecraft:zombie_wall_head[facing=west] strict
setblock 0 95 57 minecraft:zombie_head strict
setblock 1 93 56 minecraft:zombie_wall_head[facing=east] strict
setblock 0 93 56 minecraft:zombie_wall_head[facing=west] strict
setblock 0 94 56 minecraft:zombie_wall_head[facing=west] strict
setblock 0 95 56 minecraft:zombie_head strict

execute positioned 0.53 93.00 56.56 run tag @e[type=player,gamemode=!spectator,dx=0.5] add ff_t_rex_display_push
execute positioned 1.21 93.50 57.36 run tag @e[type=player,gamemode=!spectator,dx=0.0] add ff_t_rex_display_push
execute positioned 1.79 93.50 57.80 run tag @e[type=player,gamemode=!spectator,dy=0.2] add ff_t_rex_display_push
execute as @a[tag=ff_t_rex_display_push] at @s run tp ~ 95.5 ~
execute as @a[tag=ff_t_rex_display_push] run damage @s 0.001 minecraft:mob_attack by @e[limit=1,type=minecraft:item_display,tag=fh_t_rex_skull]
tag @a[tag=ff_t_rex_display_push] remove ff_t_rex_display_push
