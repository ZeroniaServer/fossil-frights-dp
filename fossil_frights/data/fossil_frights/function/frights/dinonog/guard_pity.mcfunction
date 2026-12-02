# Currently unused, will need evaluating to see if this will be needed after testing the lowered drain rate in heists

# execute if score $heist_loot ff_heist matches 899.. if score $heist_timer ff_heist matches 1200.. if score #heist_guard_pity ff_heist matches ..0 run scoreboard players set #heist_guard_pity ff_heist 1
# execute if score $heist_loot ff_heist matches 799.. if score $heist_timer ff_heist matches 2400.. if score #heist_guard_pity ff_heist matches ..0 run scoreboard players set #heist_guard_pity ff_heist 1
# execute if score $heist_loot ff_heist matches 699.. if score $heist_timer ff_heist matches 3600.. if score #heist_guard_pity ff_heist matches ..0 run scoreboard players set #heist_guard_pity ff_heist 1
# execute if score $heist_loot ff_heist matches 599.. if score $heist_timer ff_heist matches 4800.. if score #heist_guard_pity ff_heist matches ..0 run scoreboard players set #heist_guard_pity ff_heist 1
# execute if score $heist_loot ff_heist matches 499.. if score $heist_timer ff_heist matches 6000.. if score #heist_guard_pity ff_heist matches ..0 run scoreboard players set #heist_guard_pity ff_heist 1
# execute if score $heist_loot ff_heist matches 399.. if score $heist_timer ff_heist matches 7200.. if score #heist_guard_pity ff_heist matches ..0 run scoreboard players set #heist_guard_pity ff_heist 1
# execute if score $heist_loot ff_heist matches 299.. if score $heist_timer ff_heist matches 8400.. if score #heist_guard_pity ff_heist matches ..0 run scoreboard players set #heist_guard_pity ff_heist 1
# execute if score $heist_loot ff_heist matches 199.. if score $heist_timer ff_heist matches 9600.. if score #heist_guard_pity ff_heist matches ..0 run scoreboard players set #heist_guard_pity ff_heist 1
# execute if score $heist_loot ff_heist matches 99.. if score $heist_timer ff_heist matches 10800.. if score #heist_guard_pity ff_heist matches ..0 run scoreboard players set #heist_guard_pity ff_heist 1

# execute if score #heist_guard_pity ff_heist matches 1.. run scoreboard players operation #dinonog_drain ff_dinonog /= #2 ff_constant
# execute if score #heist_guard_pity ff_heist matches 1.. run scoreboard players set #heist_guard_pity ff_heist 0

# execute if score #dinonog_drain ff_dinonog matches ..0 run scoreboard players set #dinonog_drain ff_dinonog 1

