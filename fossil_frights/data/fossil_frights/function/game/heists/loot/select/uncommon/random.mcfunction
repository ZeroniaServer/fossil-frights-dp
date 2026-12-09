execute if score $heist_roll ff_heist matches 1 run function fossil_frights:game/heists/loot/select/uncommon/febreeze_rod
execute if score $heist_roll ff_heist matches 2 run function fossil_frights:game/heists/loot/select/uncommon/chlorine_tablet
execute if score $heist_roll ff_heist matches 3 run function fossil_frights:game/heists/loot/select/uncommon/scrap_metal
execute if score $heist_roll ff_heist matches 4 run function fossil_frights:game/heists/loot/select/uncommon/soap
execute if score $heist_roll ff_heist matches 5 run function fossil_frights:game/heists/loot/select/uncommon/dry_ice
execute if score $heist_roll ff_heist matches 6 run function fossil_frights:game/heists/loot/select/uncommon/fire_tablet
execute if score $heist_roll ff_heist matches 7 run function fossil_frights:game/heists/loot/select/uncommon/golden_nautilus
execute if score $heist_roll ff_heist matches 8 run function fossil_frights:game/heists/loot/select/uncommon/skeleton_plushie
execute if score $heist_roll ff_heist matches 9 run function fossil_frights:game/heists/loot/select/uncommon/fish_food
execute if score $heist_roll ff_heist matches 10 run function fossil_frights:game/heists/loot/select/uncommon/empty_popcorn_bucket
execute if score $heist_roll ff_heist matches 11 run function fossil_frights:game/heists/loot/select/uncommon/pink_jelly
execute if score $heist_roll ff_heist matches 12 run function fossil_frights:game/heists/loot/select/uncommon/leather
execute if score $heist_roll ff_heist matches 13 run function fossil_frights:game/heists/loot/select/uncommon/cotton_candy
execute if score $heist_roll ff_heist matches 14 run function fossil_frights:game/heists/loot/select/uncommon/credit_reel
execute if score $heist_roll ff_heist matches 15 run function fossil_frights:game/heists/loot/select/uncommon/icy_sherd
execute if score $heist_roll ff_heist matches 16 run function fossil_frights:game/heists/loot/select/uncommon/carrot_cake
execute if score $heist_roll ff_heist matches 17 run function fossil_frights:game/heists/loot/select/uncommon/frightmas_star
execute if score $heist_roll ff_heist matches 18 run function fossil_frights:game/heists/loot/select/uncommon/pumpkin
execute if score $heist_roll ff_heist matches 20 run function fossil_frights:game/heists/loot/select/uncommon/coal
execute if score $heist_roll ff_heist matches 21 run function fossil_frights:game/heists/loot/select/uncommon/hot_chocolate

execute if predicate fossil_frights:game_state/duel_mode_active store result storage fossil_frights:heist_loot index int 1 run scoreboard players get $heist_loot_index ff_heist_loot_memory
execute if predicate fossil_frights:game_state/duel_mode_active run function fossil_frights:game/heists/loot/select/duel/save_loot with storage fossil_frights:heist_loot