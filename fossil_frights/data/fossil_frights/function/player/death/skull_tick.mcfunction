scoreboard players add @e[type=minecraft:text_display,tag=ff_death_skull] ff_dummy 1
execute as @e[type=minecraft:text_display,tag=ff_death_skull,scores={ff_dummy=1}] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.875f,0f],scale:[7f,7f,7f]}}
execute as @e[type=minecraft:text_display,tag=ff_death_skull,scores={ff_dummy=5}] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f]}}
kill @e[type=minecraft:text_display,tag=ff_death_skull,scores={ff_dummy=12..}]
execute if entity @e[type=minecraft:text_display,tag=ff_death_skull,limit=1] run schedule function fossil_frights:player/death/skull_tick 1t replace
