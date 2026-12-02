execute as @a[predicate=fossil_frights:player/team/thief,tag=!ff_invisibility_fx,predicate=fossil_frights:entity/effects/invisibility] run function fossil_frights:game/heists/invisibility_fx/check_player
execute as @a[predicate=fossil_frights:player/team/thief,tag=ff_invisibility_fx,predicate=!fossil_frights:entity/effects/invisibility] run function fossil_frights:game/heists/invisibility_fx/check_player

schedule function fossil_frights:game/heists/invisibility_fx/tick 1t
