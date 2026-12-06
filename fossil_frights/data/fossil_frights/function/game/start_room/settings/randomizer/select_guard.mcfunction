execute unless score #reshuffle_count ff_join_balance matches 1.. run return 0
scoreboard players set #reshuffle_min ff_join_balance 2147483647
tag @a remove ff_reshuffle_candidate
execute as @a[tag=ff_reshuffle_pending,sort=random] run function fossil_frights:game/start_room/settings/randomizer/consider_guard
tag @a[tag=ff_reshuffle_candidate,limit=1] add ff_reshuffle_guard
tag @a[tag=ff_reshuffle_candidate] remove ff_reshuffle_pending
scoreboard players remove #reshuffle_count ff_join_balance 1
function fossil_frights:game/start_room/settings/randomizer/select_guard
