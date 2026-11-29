# Rare or Heavy loot was just stolen: blare the alarm and slam the security gates.
# Ice sculpture does not trigger alarms/gates
execute if score $rare_heavy_exact ff_heist matches 1 if score $loot_ice_sculpture ff_heist_loot_state matches 2 run return 0
function fossil_frights:game/heists/alarm_effects/start
execute as @a[predicate=fossil_frights:player/team/guard] at @s run playsound fossil_frights:heists.alarm master @s ~ ~ ~ 1 1
execute as @a[predicate=fossil_frights:player/team/thief] at @s run playsound fossil_frights:heists.alarm master @s ~ ~ ~ 1 1
execute as @a[predicate=fossil_frights:player/team/spectator] at @s run playsound fossil_frights:heists.alarm master @s ~ ~ ~ 1 1
function fossil_frights:hazard/start/security
scoreboard players set $security_by_loot ff_heist 1
