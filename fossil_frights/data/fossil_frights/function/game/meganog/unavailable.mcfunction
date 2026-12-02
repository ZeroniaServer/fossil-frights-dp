scoreboard players set @s ff_actionbar_manager.slot.generic 65
tag @s remove ff_actionbar.fading_out
scoreboard players display numberformat @s ff_actionbar_manager.slot.generic fixed {translate:"ff.actionbar.meganog_unavailable",color:"red"}
schedule function fossil_frights:player/actionbar/manager 1t append
