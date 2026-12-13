execute unless loaded -6 79 5 run return run schedule function fossil_frights:leaderboards/display/rebuild 1t

scoreboard players set $leaderboard_display_ready ff_lb_calc 0
function fossil_frights:leaderboards/display/cleanup
function fossil_frights:leaderboards/display/setup
function fossil_frights:leaderboards/display/update
execute if entity @e[type=minecraft:text_display,tag=ff_lb_board,limit=1] if entity @e[type=minecraft:text_display,tag=ff_lb_board_pagination,limit=1] if entity @e[type=minecraft:text_display,tag=ff_lb_board_party_time,limit=1] if entity @e[type=minecraft:text_display,tag=ff_lb_board_party_players_1,limit=1] if entity @e[type=minecraft:text_display,tag=ff_lb_board_party_players_2,limit=1] if entity @e[type=minecraft:text_display,tag=ff_lb_board_party_players_3,limit=1] if entity @e[type=minecraft:text_display,tag=ff_lb_board_party_label,limit=1] if entity @e[type=minecraft:interaction,tag=ff_lb_nav_v8_next,limit=1] if entity @e[type=minecraft:interaction,tag=ff_lb_nav_v8_prev,limit=1] run scoreboard players set $leaderboard_display_ready ff_lb_calc 1
