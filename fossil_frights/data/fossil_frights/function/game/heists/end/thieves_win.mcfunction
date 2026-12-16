execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 1 if score $heist_loot ff_heist >= #heist_goal ff_heist run stopsound @a record fossil_frights:heists.music
execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 1 if score $heist_loot ff_heist >= #heist_goal ff_heist as @a[predicate=fossil_frights:player/is_playing] at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 1 1
execute if predicate fossil_frights:game_state/duel_mode_active run return run function fossil_frights:game/heists/end/duel
stopsound @a record fossil_frights:heists.music
function fossil_frights:messages/heists/thieves_win
execute as @a[predicate=fossil_frights:player/team/thief] run function fossil_frights:items/confetti_cannon/give_remote
function fossil_frights:game/heists/victory/thieves
function fossil_frights:game/heists/end/post_game_stats
execute as @a[predicate=fossil_frights:player/team/thief] run function fossil_frights:messages/heists/victory_leave_winner
execute as @a[predicate=fossil_frights:player/team/guard] run function fossil_frights:messages/heists/victory_leave_loser
function fossil_frights:game/heists/end/win_common
