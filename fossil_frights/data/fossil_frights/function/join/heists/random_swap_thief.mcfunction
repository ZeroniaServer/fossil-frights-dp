execute as @a[predicate=fossil_frights:player/team/thief,scores={ff_balance=..-2},gamemode=!spectator,sort=random,limit=1] run function fossil_frights:join/heists/random_move_guard
return run function fossil_frights:join/thief
