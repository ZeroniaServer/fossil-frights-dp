execute positioned as @s if block ~ ~ ~ #fossil_frights:air_like if block ~ ~-1 ~ #fossil_frights:walls_and_fences run tp @s ~ ~-0.5 ~
execute positioned as @s if block ~ ~ ~ minecraft:powder_snow align y run tp @s ~ ~1 ~
execute positioned as @s if block ~ ~ ~ minecraft:powder_snow align y run tp @s ~ ~1 ~
execute positioned as @s if block ~ ~ ~ minecraft:snow run tp @s ~ ~0.125 ~
execute positioned as @s if block ~ ~ ~ minecraft:crimson_pressure_plate run tp @s ~ ~0.25 ~
execute positioned as @s if block ~ ~ ~ minecraft:warped_pressure_plate run tp @s ~ ~0.375 ~
execute positioned as @s if block ~ ~ ~ minecraft:lectern unless block ~ ~0.5 ~ minecraft:lectern run tp @s ~ ~0.25 ~
execute positioned as @s if block ~ ~ ~ #minecraft:pressure_plates unless block ~ ~ ~ minecraft:crimson_pressure_plate unless block ~ ~ ~ minecraft:warped_pressure_plate run tp @s ~ ~0.0625 ~
