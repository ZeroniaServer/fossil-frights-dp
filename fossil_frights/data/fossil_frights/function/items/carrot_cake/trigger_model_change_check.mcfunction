advancement revoke @s only fossil_frights:items/carrot_cake/trigger_model_change_check

tag @s[type=minecraft:player] add ff_using_carrot_cake_on_a_stick_model
schedule function fossil_frights:items/carrot_cake/started_riding 1t append
