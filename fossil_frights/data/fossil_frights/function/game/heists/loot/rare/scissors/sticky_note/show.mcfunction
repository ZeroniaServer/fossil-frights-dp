execute unless score #sticky_note ff_display_visible matches 1 as @e[limit=1,type=minecraft:item_display,tag=fh_sticky_note] run data modify entity @s view_range set value 1
execute unless score #sticky_note ff_display_visible matches 1 as @e[limit=1,type=minecraft:text_display,tag=fh_sticky_note_text] run data modify entity @s view_range set value 1
execute unless score #sticky_note ff_display_visible matches 1 if predicate fossil_frights:game_state/duel_mode_active as @e[limit=1,type=minecraft:item_display,tag=fh_thief_sticky_note] run data modify entity @s view_range set value 1
execute unless score #sticky_note ff_display_visible matches 1 if predicate fossil_frights:game_state/duel_mode_active as @e[limit=1,type=minecraft:text_display,tag=fh_thief_sticky_note_text] run data modify entity @s view_range set value 1

scoreboard players set #sticky_note ff_display_visible 1

scoreboard players set #text_changed ff_dummy 0
execute as @e[limit=1,type=minecraft:item_display,tag=fh_scissors,tag=ff_heist_scissors_active] run function fossil_frights:game/heists/loot/rare/scissors/sticky_note/set_text

execute if score #text_changed ff_dummy matches 1 run data modify entity @e[type=minecraft:text_display,tag=fh_sticky_note_text,limit=1] text set from storage fossil_frights:sticky_note text
execute if score #text_changed ff_dummy matches 1 if predicate fossil_frights:game_state/duel_mode_active unless data storage fossil_frights:sticky_note {text:{translate:"ff.heists.scissors.note.above",color:"black"}} run return run data modify entity @e[type=minecraft:text_display,tag=fh_thief_sticky_note_text,limit=1] text set from storage fossil_frights:sticky_note text
execute if score #text_changed ff_dummy matches 1 if predicate fossil_frights:game_state/duel_mode_active run data modify entity @e[type=minecraft:text_display,tag=fh_thief_sticky_note_text,limit=1] text set value {translate:"ff.heists.scissors.note.start_room",color:"black"}