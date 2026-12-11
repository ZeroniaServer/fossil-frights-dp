# Team counts
execute store result score $duel_guards ff_game_state if entity @a[predicate=fossil_frights:player/team/guard]
execute store result score $duel_thieves ff_game_state if entity @a[predicate=fossil_frights:player/team/thief]
# Close doors
execute if score $duel_guards ff_game_state matches 2.. if score $duel_thieves ff_game_state matches 2.. if entity @e[type=minecraft:item_display,tag=ff_front_door,scores={ff_door_target=1..}] run function fossil_frights:animations/front_door/close
# Open doors
execute if score $duel_guards ff_game_state matches ..1 if entity @e[type=minecraft:item_display,tag=ff_front_door,scores={ff_door_target=..0}] run function fossil_frights:animations/front_door/open
execute if score $duel_thieves ff_game_state matches ..1 if entity @e[type=minecraft:item_display,tag=ff_front_door,scores={ff_door_target=..0}] run function fossil_frights:animations/front_door/open
