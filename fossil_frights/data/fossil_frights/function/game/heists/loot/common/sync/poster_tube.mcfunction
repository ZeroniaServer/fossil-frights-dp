execute unless score $loot_poster_tube ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_poster_tube_click]
execute if score $loot_poster_tube ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_poster_tube_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/poster_tube
execute if score $loot_poster_tube ff_heist_loot_state matches 0..1 run function fossil_frights:display/poster_tube/show
execute if score $loot_poster_tube ff_heist_loot_state matches 2..3 run function fossil_frights:display/poster_tube/hide
