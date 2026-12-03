scoreboard players remove @a[scores={ff_ice_sculpture_salt_use=1..}] ff_ice_sculpture_salt_use 1
scoreboard players reset @a[scores={ff_ice_sculpture_salt_use=..0}] ff_ice_sculpture_salt_use

execute if entity @a[limit=1,scores={ff_ice_sculpture_salt_use=1..}] run schedule function fossil_frights:items/ice_sculpture_salt/continuous_use_tick 1t
