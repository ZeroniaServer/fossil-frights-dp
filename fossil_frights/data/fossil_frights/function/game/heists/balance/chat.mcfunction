scoreboard players set @s ff_balance_chat 0
tag @s add ff_balance_chat_viewer
execute as @a run function fossil_frights:game/heists/balance/chat_player
tag @s remove ff_balance_chat_viewer
