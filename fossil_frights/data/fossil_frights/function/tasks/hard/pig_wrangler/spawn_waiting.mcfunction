execute as @e[type=minecraft:pig,tag=ff_pig_wrangler_pig] run function fossil_frights:util/entity/kill_discretely
summon minecraft:pig 70 80 57 {Tags:["ff_pig_wrangler_pig","ff_pig_wrangler_pig.idle"],Team:"ff_pink_pig",Invulnerable:true,PersistenceRequired:true,equipment:{feet:{id:"minecraft:leather_boots"}}}
attribute @e[limit=1,type=minecraft:pig,tag=ff_pig_wrangler_pig] minecraft:movement_speed base set 0
