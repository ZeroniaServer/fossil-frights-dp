rotate @e[limit=1,tag=ff_game_over_animation.boss_mannequin] facing entity @a[limit=1,predicate=fossil_frights:player/team/guard] feet

execute if score $defeat_anim ff_game_state matches 1 run schedule function fossil_frights:animations/defeat/tick 1t
