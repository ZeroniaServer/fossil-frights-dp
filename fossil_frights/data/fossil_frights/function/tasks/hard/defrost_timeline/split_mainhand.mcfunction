item modify entity @s weapon.mainhand {type:"minecraft:set_custom_data",tag:{ff_defrost_used:true}}
execute store success score #defrost_split ff_dummy run loot give @s loot {pools:[{rolls:1,entries:[{type:"minecraft:slots",slot_source:{type:"minecraft:slot_range",source:"this",slots:"weapon.mainhand"}}],modifier:[{type:"minecraft:set_count",count:-1,add:true},{type:"minecraft:set_custom_data",tag:{ff_defrost_used:false}}]}]}
execute if score #defrost_split ff_dummy matches 1 run item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:1}
