scoreboard players reset @s ff_dead

function fossil_frights:player/respawn/choose_case

execute if score $victory_complete ff_game_state matches 1 if predicate fossil_frights:player/is_playing run function fossil_frights:command/leave
