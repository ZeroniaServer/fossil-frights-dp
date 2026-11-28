execute unless score $loot_vault ff_heist_loot_state matches 1 run kill @e[type=minecraft:interaction,tag=ff_heist_loot_vault_click]
execute if score $loot_vault ff_heist_loot_state matches 1 unless entity @e[type=minecraft:interaction,tag=ff_heist_loot_vault_click,limit=1] run function fossil_frights:game/heists/loot/heavy/spawn/vault
execute if score $loot_vault ff_heist_loot_state matches 0..1 run function fossil_frights:display/vault/show
execute if score $loot_vault ff_heist_loot_state matches 2..3 run function fossil_frights:display/vault/hide
