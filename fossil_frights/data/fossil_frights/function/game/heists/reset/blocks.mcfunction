function fossil_frights:game/heists/day_tracker/restore
fill -5 109 52 -5 111 54 minecraft:oxidized_copper_bars
fill 0 111 51 0 109 51 minecraft:oxidized_copper_bars
fill 9 109 52 9 111 54 minecraft:oxidized_copper_bars
setblock 9 109 53 minecraft:oxidized_copper_bars[north=true,south=true] strict
setblock -5 109 53 minecraft:oxidized_copper_bars[north=true,south=true] strict
# place template fossil_frights:stairway/ice_stairway_0 -35 75 52 none none 1 0 strict
execute if predicate fossil_frights:game_state/heist_mode_active run function fossil_frights:game/heists/waiting_text/show
