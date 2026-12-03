tag @s remove ff_has_dinonog
advancement revoke @s only fossil_frights:items/frightmas/dinonog/consume
tag @s add ff_dinonog_onboarded
execute unless predicate fossil_frights:game_state/game_running run return 0
execute if predicate fossil_frights:game_state/heist_mode_active unless entity @s[predicate=fossil_frights:player/team/guard] run return 0
scoreboard players add #dinonog_bar ff_dinonog 3600
execute if score #dinonog_bar ff_dinonog matches 7201.. run scoreboard players set #dinonog_bar ff_dinonog 7200
scoreboard players set #dinonog_bar ff_evilnog 0
scoreboard players add @s ff_heist_dinonog_drank_round 1
function fossil_frights:frights/dinonog/update
