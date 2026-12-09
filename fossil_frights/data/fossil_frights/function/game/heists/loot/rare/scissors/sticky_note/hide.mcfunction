execute unless score #sticky_note ff_display_visible matches 0 as @e[limit=1,type=minecraft:item_display,tag=fh_sticky_note] run data modify entity @s view_range set value 0
execute unless score #sticky_note ff_display_visible matches 0 as @e[limit=1,type=minecraft:text_display,tag=fh_sticky_note_text] run data modify entity @s view_range set value 0

execute unless score #sticky_note ff_display_visible matches 0 if predicate fossil_frights:game_state/duel_mode_active as @e[limit=1,type=minecraft:item_display,tag=fh_thief_sticky_note] run data modify entity @s view_range set value 0
execute unless score #sticky_note ff_display_visible matches 0 if predicate fossil_frights:game_state/duel_mode_active as @e[limit=1,type=minecraft:text_display,tag=fh_thief_sticky_note_text] run data modify entity @s view_range set value 0

scoreboard players set #sticky_note ff_display_visible 0
