execute if entity @s[gamemode=spectator] run return 0

execute if predicate fossil_frights:player/is_playing_temple_run run function fossil_frights:lobby_games/temple_run/reset_player
function fossil_frights:lobby_games/ant_fight/music/stop
function fossil_frights:lobby_games/parkour/music/stop
function fossil_frights:lobby_games/temple_run/music/stop
function fossil_frights:lobby_games/sulfur_strikers/music/stop
function fossil_frights:player/effects/lobby_reset
