execute if score @s ff_balance < #reshuffle_min ff_join_balance run tag @a remove ff_reshuffle_candidate
execute if score @s ff_balance < #reshuffle_min ff_join_balance run scoreboard players operation #reshuffle_min ff_join_balance = @s ff_balance
execute if score @s ff_balance = #reshuffle_min ff_join_balance unless entity @a[tag=ff_reshuffle_candidate,limit=1] run tag @s add ff_reshuffle_candidate
