execute as @a[scores={ff_bouncy_lily_pad_guardrails=1..}] run attribute @s minecraft:air_drag_modifier modifier add fossil_frights:bouncy_lily_pad_guardrails 1 add_multiplied_total
execute as @a[scores={ff_bouncy_lily_pad_guardrails=1..},x_rotation=-90..-10] at @s positioned -23.5 ~ 32.5 unless entity @s[distance=..0.19] positioned as @s facing -23.5 ~ 32.5 positioned ^ ^ ^0.1 run tp @s ~ ~ ~

scoreboard players remove @a[scores={ff_bouncy_lily_pad_guardrails=1..}] ff_bouncy_lily_pad_guardrails 1
execute as @a[scores={ff_bouncy_lily_pad_guardrails=..0}] run attribute @s minecraft:air_drag_modifier modifier remove fossil_frights:bouncy_lily_pad_guardrails
scoreboard players reset @a[scores={ff_bouncy_lily_pad_guardrails=..0}] ff_bouncy_lily_pad_guardrails

execute if entity @a[limit=1,scores={ff_bouncy_lily_pad_guardrails=1..}] run schedule function fossil_frights:player/bouncy_lily_pad/guardrails/tick 1t
