scoreboard players set @s ff_actionbar_manager.slot.keys 65
scoreboard players display numberformat @s ff_actionbar_manager.slot.keys fixed {translate:"ff.heists.key.returned",color:"gold"}
schedule function fossil_frights:player/actionbar/manager 1t append
execute at @s run playsound minecraft:block.amethyst_cluster.place player @s ~ ~ ~ 1 1.5
