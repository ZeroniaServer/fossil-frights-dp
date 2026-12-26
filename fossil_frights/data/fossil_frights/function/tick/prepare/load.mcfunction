execute unless score #tick.ready ff_global matches 1 run return 0

execute if score #tick.loaded ff_global matches 1 run return 0
scoreboard players set #tick.loaded ff_global 1
execute in minecraft:overworld positioned 0.5 0.0 0.5 rotated 0 0 run function fossil_frights:load
