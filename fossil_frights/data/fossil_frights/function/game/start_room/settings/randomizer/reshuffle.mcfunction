tag @a remove ff_reshuffle_pending
tag @a remove ff_reshuffle_guard
tag @a remove ff_reshuffle_candidate
execute as @a[predicate=fossil_frights:player/team/guard] run tag @s add ff_reshuffle_pending
execute as @a[predicate=fossil_frights:player/team/thief] run tag @s add ff_reshuffle_pending
execute store result score #reshuffle_count ff_join_balance if entity @a[tag=ff_reshuffle_pending]
scoreboard players add #reshuffle_count ff_join_balance 1
scoreboard players set #reshuffle_two ff_join_balance 2
scoreboard players operation #reshuffle_count ff_join_balance /= #reshuffle_two ff_join_balance
scoreboard players add @a[tag=ff_reshuffle_pending] ff_balance 0
function fossil_frights:game/start_room/settings/randomizer/select_guard
execute as @a[tag=ff_reshuffle_guard,predicate=fossil_frights:player/team/thief] run function fossil_frights:join/heists/random_move_guard
execute as @a[tag=ff_reshuffle_pending,predicate=fossil_frights:player/team/guard] run function fossil_frights:join/heists/random_swap_guard
tag @a remove ff_reshuffle_pending
tag @a remove ff_reshuffle_guard
tag @a remove ff_reshuffle_candidate
