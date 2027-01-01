execute as @e[type=minecraft:mannequin,tag=ff_game_over_animation] run function fossil_frights:entity/kill_discretely
kill @e[tag=ff_game_over_animation]
scoreboard players set $defeat_anim ff_game_state 0
execute positioned -32.5 81.0 72.5 run tag @e[limit=1,sort=nearest,type=minecraft:item_display,tag=ff_door] remove ff_door.one_way.front
schedule clear fossil_frights:animations/defeat/tick
schedule clear fossil_frights:animations/defeat/say_hey
schedule clear fossil_frights:animations/defeat/desaturate
schedule clear fossil_frights:animations/defeat/title_fired
schedule clear fossil_frights:animations/defeat/title_fired_2
schedule clear fossil_frights:animations/defeat/title_fired_3
schedule clear fossil_frights:animations/defeat/title_fired_4
schedule clear fossil_frights:animations/defeat/title_fired_5
schedule clear fossil_frights:animations/defeat/title_fired_6
schedule clear fossil_frights:animations/defeat/title_fired_7
schedule clear fossil_frights:animations/defeat/finish
