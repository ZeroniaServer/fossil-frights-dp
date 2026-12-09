execute unless score $loot_fishing_rod ff_heist_loot_state matches 0 run return 0
scoreboard players set $loot_fishing_rod ff_heist_loot_state 1
scoreboard players set $loot_fishing_rod ff_heist_loot_value 100
scoreboard players operation $loot_fishing_rod ff_heist_sidebar = $heist_sidebar_slot ff_heist
scoreboard players remove $heist_sidebar_slot ff_heist 1
scoreboard players add $heist_common_selected ff_heist 1
scoreboard players set $heist_loot_select_success ff_heist 1
scoreboard players set $heist_loot_select_success ff_heist 1