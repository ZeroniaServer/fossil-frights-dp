$tellraw @a {translate:"ff.messages.announcement",color:"gold",with:[{translate:"ff.duel.winner",fallback:"%s won the duel by capturing $%s in Round %s.",with:[{selector:"@a[predicate=fossil_frights:player/team/$(team)]",color:"$(color)",separator:{translate:"ff.separator.and",color:"gold"}},{score:{name:"$(score)",objective:"$(objective)"}},{text:"$(round)"}]}]}
$execute as @a[predicate=fossil_frights:player/team/$(team)] run function fossil_frights:items/confetti_cannon/give_remote
$title @a[predicate=fossil_frights:player/team/$(team)] times 10 70 20
$title @a[predicate=fossil_frights:player/team/$(team)] title [{"text":"","font":"fossil_frights:title_overlays/victory_title","italic":false,"shadow_color":0}]
function fossil_frights:game/victory/fireworks/museum
$execute as @a[predicate=fossil_frights:player/team/$(team)] at @s run function fossil_frights:game/victory/fireworks/player
