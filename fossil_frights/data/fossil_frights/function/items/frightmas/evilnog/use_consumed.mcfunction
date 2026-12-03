advancement revoke @s only fossil_frights:items/frightmas/evilnog/consume
execute unless predicate fossil_frights:game_state/heist_mode_active run return 0
execute unless entity @s[predicate=fossil_frights:player/team/thief,gamemode=!spectator] run return 0

scoreboard players operation #dinonog_bar_last ff_dinonog = #dinonog_bar ff_dinonog

execute if score #dinonog_bar ff_dinonog matches 0 run scoreboard players set #h_was_zero ff_hallucination 1
execute if score #dinonog_bar ff_dinonog matches 0 run scoreboard players set #h_timer ff_hallucination 0
execute if score #dinonog_bar ff_dinonog matches -7200.. run scoreboard players remove #dinonog_bar ff_dinonog 3600
execute if score #dinonog_bar ff_dinonog matches ..-7200 run scoreboard players set #dinonog_bar ff_dinonog -7200

execute if score #dinonog_bar_last ff_dinonog matches 1.. if score #dinonog_bar ff_dinonog matches ..0 run scoreboard players operation #dinonog_bar ff_dinonog /= #2 ff_constant
execute if score #dinonog_bar_last ff_dinonog matches ..0 if score #dinonog_bar ff_dinonog matches ..0 run scoreboard players add #dinonog_bar ff_dinonog 1300

scoreboard players add @s ff_heist_dinonog_drank_round 1
function fossil_frights:frights/dinonog/update
