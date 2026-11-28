execute unless score $loot_mammoth_tusk ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_mammoth_tusk_click]
execute if score $loot_mammoth_tusk ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_mammoth_tusk_click,limit=1] run function fossil_frights:game/heists/loot/heavy/spawn/mammoth_tusk
execute if score $loot_mammoth_tusk ff_heist_loot_state matches 0..1 as @e[tag=fh_mammoth_tusk] run data modify entity @s view_range set value 1
execute if score $loot_mammoth_tusk ff_heist_loot_state matches 2..3 as @e[tag=fh_mammoth_tusk] run data modify entity @s view_range set value 0
