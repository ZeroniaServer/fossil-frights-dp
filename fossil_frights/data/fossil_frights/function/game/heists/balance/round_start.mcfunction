scoreboard players add @a[predicate=fossil_frights:player/team/guard] ff_balance 1
scoreboard players remove @a[predicate=fossil_frights:player/team/thief] ff_balance 1
execute as @a[predicate=fossil_frights:player/team/guard] run function fossil_frights:game/heists/balance/show
execute as @a[predicate=fossil_frights:player/team/thief] run function fossil_frights:game/heists/balance/show
