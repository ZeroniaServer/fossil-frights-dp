execute unless score $loot_lady_bug ff_heist_loot_state matches 1..2 run return run function fossil_frights:game/heists/loot/rare/pickup/lady_bug/hide_lock
execute if slots entity @e[type=#fossil_frights:players_and_thrown_items] fossil_frights:player/filtered/lady_bug run return run function fossil_frights:game/heists/loot/rare/pickup/lady_bug/hide_lock

execute if entity @e[limit=1,type=minecraft:item_display,tag=ff_lock_lady_bug] run return 0
particle minecraft:item{item:{id:"minecraft:stone",components:{"minecraft:item_model":"fossil_frights:display/general/lock"}}} -24.9 95.6 77.5 0 0.15 0.15 0.1 8
execute positioned -24.9375 95.0 77.5 rotated 90 0 run function fossil_frights:items/util/summon_item_display {loot_table:"fossil_frights:display/lock/lock",nbt:{Tags:["ff_lock","ff_lock_east","ff_lock_lady_bug"],width:1,height:1}}
