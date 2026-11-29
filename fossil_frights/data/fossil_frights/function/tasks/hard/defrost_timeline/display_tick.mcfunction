execute unless score @s ff_actionbar_manager.slot.defrost_timeline matches 1.. run tag @s remove ff_defrost_timeline_display
execute unless entity @s[tag=ff_defrost_timeline_display] run function fossil_frights:tasks/hard/defrost_timeline/show_actionbar
scoreboard players set @s ff_actionbar_manager.slot.defrost_timeline 2
