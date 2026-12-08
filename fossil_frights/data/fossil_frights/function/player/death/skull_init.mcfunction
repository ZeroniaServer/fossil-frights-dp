$summon minecraft:text_display ~ ~ ~ {Tags:["ff_death_skull","ff_death_skull_new"],billboard:"center",background:0,shadow:false,text_opacity:127b,text:{text:"☠",color:"$(color)"},transformation:{translation:[0f,-0.125f,0f],scale:[1f,1f,1f]}}
scoreboard players set @e[type=minecraft:text_display,tag=ff_death_skull_new,distance=..0.01] ff_dummy 0
tag @e[type=minecraft:text_display,tag=ff_death_skull_new,distance=..0.01] remove ff_death_skull_new
schedule function fossil_frights:player/death/skull_tick 1t replace
