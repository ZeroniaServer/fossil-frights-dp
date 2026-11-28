setblock 58 73 72 minecraft:crimson_fence[north=true] strict
setblock 59 73 71 minecraft:exposed_copper_trapdoor[facing=north,half=bottom,open=true] strict
setblock 59 73 72 minecraft:crimson_shelf[facing=south] strict
setblock 59 74 71 minecraft:exposed_copper_trapdoor[facing=north,half=top,open=true] strict
setblock 59 74 72 minecraft:crimson_shelf[facing=south] strict
setblock 60 73 72 minecraft:zombie_wall_head[facing=south] strict
setblock 60 73 71 minecraft:zombie_wall_head[facing=east] strict

execute positioned 59.35 72.50 72.07 positioned ~-0.5 ~ ~-0.5 as @a[dy=1] run damage @s 0.001 minecraft:mob_attack by @n[type=minecraft:item_display,distance=..2,tag=fh_warden]
