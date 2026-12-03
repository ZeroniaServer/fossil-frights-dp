tag @a remove ff_heist_stat_winner
execute as @a[tag=ff_heist_stat_participant] if score @s ff_heist_dinonog_drank_round = $heist_dinonog_drank_round_max ff_heist_dinonog_drank_round run tag @s add ff_heist_stat_winner

function fossil_frights:util/text/list_players {selector:"@a[tag=ff_heist_stat_winner]"}
tellraw @a [{translate:"ff.heists.stats.most_dinonog",color:"yellow",with:[{storage:"fossil_frights:text",nbt:"list_players",interpret:true,color:"white"},{score:{name:"$heist_dinonog_drank_round_max",objective:"ff_heist_dinonog_drank_round"},color:"white"}]}]

tag @a remove ff_heist_stat_winner
