kill @e[type=minecraft:text_display,tag=ff_heist_bounty_display]
execute if predicate fossil_frights:game_state/duel_mode_active unless entity @a[predicate=fossil_frights:player/team/guard] run kill @e[type=minecraft:text_display,tag=ff_heist_bounty_locked]
execute unless predicate fossil_frights:game_state/duel_mode_active run kill @e[type=minecraft:text_display,tag=ff_heist_bounty_locked]
kill @e[type=minecraft:interaction,tag=ff_heist_bounty_click]