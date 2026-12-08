particle minecraft:flash{color:[1.0,0.33,0.33,1.0]} ~ ~1.2 ~ 0 0 0 1 1
execute positioned ~ ~1.2 ~ run function fossil_frights:player/death/skull_init {color:"#ff5555"}
playsound minecraft:item.mace.smash_air player @a[predicate=fossil_frights:player/team/guard] ~ ~ ~ 1 1
execute store result score #coins_in_inventory ff_dummy if items entity @s fossil_frights:player/all *[minecraft:custom_data~{itemID:"dinocoin"}]
execute unless score #coins_in_inventory ff_dummy matches 2.. run return 0
playsound minecraft:block.note_block.bell player @a[distance=..10] ~ ~ ~ 1 1.5
loot spawn ~ ~ ~ loot fossil_frights:items/dinocoin
clear @s *[custom_data~{itemID:"dinocoin"}]
