execute unless score $loot_ghast_plushie ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_ghast_plushie_click]
execute if score $loot_ghast_plushie ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_ghast_plushie_click,limit=1] run function fossil_frights:game/heists/loot/common/spawn/ghast_plushie
execute if score $loot_ghast_plushie ff_heist_loot_state matches 0..1 run function fossil_frights:display/ghast_plushie/show
execute if score $loot_ghast_plushie ff_heist_loot_state matches 2..3 run function fossil_frights:display/ghast_plushie/hide
