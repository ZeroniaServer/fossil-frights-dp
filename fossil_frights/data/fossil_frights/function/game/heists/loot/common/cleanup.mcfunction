function fossil_frights:display/poster_tube/show
function fossil_frights:display/ghast_plushie/show
function fossil_frights:display/lollipop/show
function fossil_frights:display/fishing_rod/show
function fossil_frights:display/burger/show
function fossil_frights:display/chocolate_cake/show
function fossil_frights:display/popcorn/show
function fossil_frights:display/ancient_scripture/show
function fossil_frights:display/chondrite/show
function fossil_frights:display/sand_dollar/show
function fossil_frights:display/fossilized_trilobite/show
function fossil_frights:display/piglin_head/show
function fossil_frights:display/golden_sword/show
function fossil_frights:display/ancient_portal_core/show
function fossil_frights:display/spyglass/show
execute as @e[tag=fh_diamond] run data modify entity @s view_range set value 1
execute as @e[tag=fh_gingerbread_man] run data modify entity @s view_range set value 1
execute as @e[tag=fh_stockings] run data modify entity @s view_range set value 1
execute as @e[tag=fh_pearl] run data modify entity @s view_range set value 1
execute as @e[tag=fh_lost_egg] run data modify entity @s view_range set value 1
execute as @e[tag=fh_armor_trim] run data modify entity @s view_range set value 1
execute as @e[tag=fh_penguin_eggs] run data modify entity @s view_range set value 1
execute as @e[type=minecraft:item_display,tag=fh_claw,limit=1] run data modify entity @s view_range set value 1
tp @e[type=minecraft:item_display,tag=ff_clawed_present,limit=1] -1.3125 72.75 28.5
