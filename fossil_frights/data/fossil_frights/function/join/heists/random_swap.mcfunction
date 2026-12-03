execute as @a[predicate=fossil_frights:player/team/guard,scores={ff_balance=2..},gamemode=!spectator,sort=random,limit=1] run function fossil_frights:join/heists/random_swap_guard
return run function fossil_frights:join/guard/heist_enter
