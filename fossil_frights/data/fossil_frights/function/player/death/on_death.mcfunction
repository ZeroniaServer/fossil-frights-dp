advancement revoke @s only fossil_frights:player/death

execute if predicate fossil_frights:player/is_playing run scoreboard players add @s ff_deaths_while_playing 1

# Thieves lose their inventory immediately on death
execute if predicate fossil_frights:game_state/game_mode/heists if predicate fossil_frights:player/team/thief run clear @s *[!custom_data~{ff_heist_rules:{keep_on_thief_death:true}}]

