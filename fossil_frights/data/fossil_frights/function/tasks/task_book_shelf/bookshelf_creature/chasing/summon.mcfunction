execute if score #bookshelf_creature_active ff_global matches 1.. run return 0

scoreboard players set #bookshelf_creature_active ff_global 1
execute store result score #bookshelf_creature_start_timestamp ff_global run compute default integer fossil_frights:gametime

summon minecraft:vindicator ~ ~ ~ {Tags:["ff_bookshelf_creature","ff_bookshelf_creature.driver","ff_bookshelf_creature.driver.new","ff_bookshelf_creature.chasing"],Rotation:[180,0],PersistenceRequired:true,Silent:true,Health:1024,attributes:[{id:"minecraft:max_health",base:1024},{id:"minecraft:movement_speed",base:0.4},{id:"minecraft:fall_damage_multiplier",base:0},{id:"minecraft:follow_range",base:2048},{id:"minecraft:attack_damage",base:0}],active_effects:[{id:"minecraft:resistance",amplifier:4,duration:-1,show_particles:false},{id:"minecraft:invisibility",duration:-1,show_particles:false}]}
summon minecraft:strider ~ ~ ~ {Tags:["ff_bookshelf_creature","ff_bookshelf_creature.body","ff_bookshelf_creature.chasing"],Team:"ff_bookshelf_creature",Rotation:[180,0],PersistenceRequired:true,Silent:true,NoAI:true,NoGravity:true,Health:1024,AbsorptionAmount:1024,attributes:[{id:"minecraft:max_health",base:1024},{id:"minecraft:movement_speed",base:0.3125},{id:"minecraft:fall_damage_multiplier",base:0}],active_effects:[{id:"minecraft:absorption",amplifier:255,duration:-1,show_particles:false},{id:"minecraft:resistance",amplifier:3,duration:-1,show_particles:false},{id:"minecraft:regeneration",amplifier:255,duration:-1,show_particles:false}],Passengers:[{id:"minecraft:item_display",Tags:["ff_bookshelf_creature","ff_bookshelf_creature.head","ff_bookshelf_creature.head.new","ff_task_book_shelf_display","ff_bookshelf_creature.chasing"],Team:"ff_bookshelf_creature",Rotation:[180,0],teleport_duration:3,Passengers:[{id:"minecraft:area_effect_cloud",Tags:["ff_bookshelf_creature","ff_bookshelf_creature.pointer","ff_bookshelf_creature.pointer.new","ff_bookshelf_creature.chasing"],Rotation:[0,90],WaitTime:2147483647,Radius:0,custom_particle:{type:"minecraft:block",block_state:"minecraft:air"}},{id:"minecraft:interaction",Tags:["ff_bookshelf_creature","ff_bookshelf_creature.hitbox","ff_bookshelf_creature.chasing"],width:1,height:-1.9,response:true}]}]}
loot replace entity @e[limit=1,type=minecraft:item_display,tag=ff_bookshelf_creature.head.new] contents loot fossil_frights:display/start_room/bookshelf_creature_head
tag @e[limit=1,type=minecraft:item_display,tag=ff_bookshelf_creature.head.new] remove ff_bookshelf_creature.head.new

data modify entity @e[limit=1,type=minecraft:area_effect_cloud,tag=ff_bookshelf_creature.pointer.new] Owner set from entity @e[limit=1,type=minecraft:vindicator,tag=ff_bookshelf_creature.driver.new] UUID
tag @e[limit=1,type=minecraft:vindicator,tag=ff_bookshelf_creature.driver.new] remove ff_bookshelf_creature.driver.new
tag @e[limit=1,type=minecraft:area_effect_cloud,tag=ff_bookshelf_creature.pointer.new] remove ff_bookshelf_creature.pointer.new

function fossil_frights:tasks/task_book_shelf/update

schedule function fossil_frights:tasks/task_book_shelf/bookshelf_creature/tick 1t append

setblock 18 71 29 minecraft:air strict
data modify entity @e[limit=1,type=minecraft:item_display,tag=ff_task_book_shelf_display,tag=!ff_bookshelf_creature] view_range set value 0
kill @e[type=minecraft:interaction,tag=ff_task_book_shelf_slot]
