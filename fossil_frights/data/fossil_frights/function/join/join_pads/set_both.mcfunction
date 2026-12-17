kill @e[tag=ff_join_pad_both]
kill @e[tag=ff_join_pad_left]
kill @e[tag=ff_join_pad_right]
scoreboard players set $join_pad_both ff_join_pads 0
scoreboard players set $join_pad_left ff_join_pads 0
scoreboard players set $join_pad_right ff_join_pads 0

$execute positioned 0.5 80.0 8.0 rotated 0 0 run function fossil_frights:items/util/summon_item_display {loot_table:"fossil_frights:display/join_pads/$(type)_beam",nbt:{Tags:["ff_join_pad_both"],brightness:{sky:15,block:15},transformation:{right_rotation:[0,0,0,1],scale:[4.999,1,1.999],left_rotation:[0,0,0,1],translation:[0,0,0]},width:5,height:1}}
$summon minecraft:text_display 0.4375 81.0 8.0 {Tags:["ff_join_pad_both"],billboard:"center",view_range:10,background:0,shadow:true,text_opacity:255,brightness:{sky:15,block:15},text:{translate:"ff.join_pad.$(type)",font:"fossil_frights:small_caps",color:"$(color)"},width:2,height:1}