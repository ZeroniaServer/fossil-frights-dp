tag @s remove ff_join_random
execute if entity @s[tag=ff_duel_full_notified,predicate=fossil_frights:location/join_pads/any] run return 0
execute if entity @s[predicate=fossil_frights:location/join_pads/any] run tag @s add ff_duel_full_notified
tellraw @s {"translate":"ff.messages.warning","color":"red","with":[{"translate":"ff.heists.team_full","fallback":"Team Full"}]}
