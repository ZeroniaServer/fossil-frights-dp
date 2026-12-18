scoreboard players remove @a[scores={ff_join_cooldown=1..}] ff_join_cooldown 1

execute if score $join_pad_both ff_join_pads matches 1 run function fossil_frights:join/join_pads/particles/show_both {color:[0.25,0.90,0.35]}
execute if score $join_pad_both ff_join_pads matches 2 run function fossil_frights:join/join_pads/particles/show_both {color:[1.00,0.90,0.20]}
execute if score $join_pad_both ff_join_pads matches 3 run function fossil_frights:join/join_pads/particles/show_both {color:[1.00,0.90,0.20]}
execute if score $join_pad_both ff_join_pads matches 4 run function fossil_frights:join/join_pads/particles/show_both {color:[1.00,0.90,0.20]}
execute if score $join_pad_both ff_join_pads matches 1 as @a[predicate=fossil_frights:location/join_pads/any,gamemode=adventure,tag=!ff_fade_tp_active,scores={ff_join_cooldown=0}] run function fossil_frights:join/guard
execute if score $join_pad_both ff_join_pads matches 2 as @a[predicate=fossil_frights:location/join_pads/any,gamemode=adventure,tag=!ff_fade_tp_active,scores={ff_join_cooldown=0}] run function fossil_frights:join/queue
execute if score $join_pad_both ff_join_pads matches 3 as @a[predicate=fossil_frights:location/join_pads/any,gamemode=adventure,tag=!ff_fade_tp_active,scores={ff_join_cooldown=0}] run function fossil_frights:join/party/enter
execute if score $join_pad_both ff_join_pads matches 4 as @a[predicate=fossil_frights:location/join_pads/any,gamemode=adventure,tag=!ff_fade_tp_active,scores={ff_join_cooldown=0}] run function fossil_frights:join/heists/random

execute if score $join_pad_left ff_join_pads matches 1 run function fossil_frights:join/join_pads/particles/show_left {color:[1.00,0.90,0.20]}
execute if score $join_pad_left ff_join_pads matches 2 run function fossil_frights:join/join_pads/particles/show_left {color:[1.00,0.67,0.00]}
execute if score $join_pad_left ff_join_pads matches 1 as @a[predicate=fossil_frights:location/join_pads/left,gamemode=adventure,tag=!ff_fade_tp_active,scores={ff_join_cooldown=0}] run function fossil_frights:join/queue
execute if score $join_pad_left ff_join_pads matches 2 as @a[predicate=fossil_frights:location/join_pads/left,gamemode=adventure,tag=!ff_fade_tp_active,scores={ff_join_cooldown=0}] run function fossil_frights:join/heists/guard

execute if score $join_pad_right ff_join_pads matches 1 run function fossil_frights:join/join_pads/particles/show_right {color:[0.80,0.80,0.80]}
execute if score $join_pad_right ff_join_pads matches 2 run function fossil_frights:join/join_pads/particles/show_right {color:[1.00,0.33,0.33]}
execute if score $join_pad_right ff_join_pads matches 1 as @a[predicate=fossil_frights:location/join_pads/right,tag=!ff_fade_tp_active,scores={ff_join_cooldown=0}] run function fossil_frights:join/join_pads/spectator_toggle
execute if score $join_pad_right ff_join_pads matches 2 as @a[predicate=fossil_frights:location/join_pads/right,gamemode=adventure,tag=!ff_fade_tp_active,scores={ff_join_cooldown=0}] run function fossil_frights:join/heists/thief