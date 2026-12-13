scoreboard players set $heist_capture_disabled ff_game_state 1
function fossil_frights:game/heists/capture_point/clear
stopsound @a record fossil_frights:heists.music
execute if score $heist_duel_round ff_game_state matches 1 as @a[predicate=fossil_frights:player/is_playing] at @s run playsound fossil_frights:ff_day_complete master @s ~ ~ ~ 1.5 1
execute if score $heist_duel_round ff_game_state matches 2 as @a[predicate=fossil_frights:player/is_playing] at @s run playsound minecraft:entity.ender_dragon.death master @s ~ ~ ~ 0.9 1
execute if score $heist_duel_round ff_game_state matches 1 run scoreboard players operation $duel_round_one ff_game_state = $heist_loot ff_heist
function fossil_frights:game/heists/end/post_game_stats
execute if score $heist_duel_round ff_game_state matches 2 as @a[predicate=fossil_frights:player/is_playing] run function fossil_frights:messages/heists/duel_leave
execute if score $heist_duel_round ff_game_state matches 2 if score $duel_round_one ff_game_state > $heist_loot ff_heist run function fossil_frights:game/heists/end/duel_winner {team:"guard",color:"yellow",round:1,score:"$duel_round_one",objective:"ff_game_state"}
execute if score $heist_duel_round ff_game_state matches 2 if score $duel_round_one ff_game_state < $heist_loot ff_heist run function fossil_frights:game/heists/end/duel_winner {team:"thief",color:"red",round:2,score:"$heist_loot",objective:"ff_heist"}
execute if score $heist_duel_round ff_game_state matches 2 if score $duel_round_one ff_game_state = $heist_loot ff_heist run tellraw @a {translate:"ff.messages.announcement",color:"gold",with:[{translate:"ff.duel.draw",fallback:"The duel is a draw! Both teams collected $%s.",with:[{score:{name:"$heist_loot",objective:"ff_heist"}}]}]}
execute if score $heist_duel_round ff_game_state matches 1 as @a[predicate=fossil_frights:player/is_playing] run function fossil_frights:messages/heists/duel_swap
function fossil_frights:game/heists/end/win_common
execute if score $heist_duel_round ff_game_state matches 0 if score $duel_round_one ff_game_state = $heist_loot ff_heist run bossbar set fossil_frights:bossbar name {font:"fossil_frights:small_caps",translate:"ff.duel.draw_title",fallback:"Duel Draw"}
