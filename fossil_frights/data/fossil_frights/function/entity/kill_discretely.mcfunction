execute at @s run tp @s ~ -10000000 ~
execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/cube_mob":{}}} run data modify entity @s Size set value 0
kill @s
