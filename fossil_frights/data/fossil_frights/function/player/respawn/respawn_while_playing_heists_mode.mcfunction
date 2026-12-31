execute if entity @s[gamemode=spectator] run return 0

execute if predicate fossil_frights:player/team/thief run return run function fossil_frights:game/heists/respawn_as_thief
execute if predicate fossil_frights:player/team/guard run return run function fossil_frights:game/heists/respawn_as_guard
