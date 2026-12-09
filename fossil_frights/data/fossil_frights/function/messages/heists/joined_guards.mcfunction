execute if score $heist_duel_swap ff_game_state matches 1 run return run tellraw @a [{"translate":"ff.messages.info","color":"yellow","with":[{"translate":"ff.messages.info.swap_guards","with":[{"selector":"@s","color":"yellow"},{"translate":"ff.messages.info.join_guards.guards","color":"gold"}]}]}]

execute if entity @s[tag=ff_join_balancing] run tellraw @a [{"translate":"ff.messages.info","color":"yellow","with":[{"translate":"ff.messages.info.join_balancing","with":[{"selector":"@s","color":"yellow"},{"translate":"ff.messages.info.join_guards.guards","color":"gold"}]}]}]
execute if entity @s[tag=ff_join_balancing] run return 0
execute if entity @s[tag=ff_join_random] run return run function fossil_frights:messages/heists/joined_guards_random
tellraw @a [{"translate":"ff.messages.info","color":"yellow","with":[{"translate":"ff.messages.info.join_guards","with":[{"selector":"@s","color":"yellow"},{"translate":"ff.messages.info.join_guards.guards","color":"gold"}]}]}]
