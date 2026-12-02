scoreboard players set @s ff_actionbar_manager.slot.generic 65
tag @s remove ff_actionbar.fading_out
scoreboard players display numberformat @s ff_actionbar_manager.slot.generic fixed {translate:"ff.actionbar.meganog_guards_nearby",color:"red"}
schedule function fossil_frights:player/actionbar/manager 1t append
tellraw @s {translate:"ff.barytender.meganog_guards_nearby",color:"white",with:[{translate:"ff.barytender.name",color:"#944D1E"},{atlas:"blocks",sprite:"fossil_frights:items/misc/dinocoin"}]}
