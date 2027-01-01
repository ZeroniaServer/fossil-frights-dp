function fossil_frights:animations/defeat/stop
scoreboard players set $defeat_anim ff_game_state 1

execute positioned -32.5 81.0 72.5 run tag @e[limit=1,sort=nearest,type=minecraft:item_display,tag=ff_door] add ff_door.one_way.front
function fossil_frights:interactions/door/close_all

function fossil_frights:animations/defeat/apply_random_skin
function fossil_frights:animations/defeat/tick
schedule function fossil_frights:animations/defeat/say_hey 1s
schedule function fossil_frights:animations/defeat/desaturate 3.5s
schedule function fossil_frights:animations/defeat/title_fired 4s
schedule function fossil_frights:animations/defeat/finish 140t
