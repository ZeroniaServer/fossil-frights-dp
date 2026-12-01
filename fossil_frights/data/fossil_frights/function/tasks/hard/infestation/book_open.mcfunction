tag @a remove ff_infestation_reader
execute positioned -31.375 82.125 79.375 as @a[distance=..3,predicate=fossil_frights:player/is_playing,gamemode=!spectator,sort=nearest,limit=1] run tag @s add ff_infestation_reader
data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f]}}
tag @s add ff_infestation_book_open
