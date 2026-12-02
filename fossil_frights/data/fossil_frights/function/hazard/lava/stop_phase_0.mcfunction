scoreboard players set #lava_mode ff_hazard_rng 0
scoreboard players set #lava_phase ff_hazard_rng 0
schedule function fossil_frights:hazard/lava/extinguish_all_guards 2t
scoreboard players set #lava_anim_phase ff_hazard_rng 0
scoreboard players set #lava_anim_timer ff_hazard_rng 0
place template fossil_frights:lava/phase_0 -26 69 17
playsound minecraft:block.fire.extinguish master @a ~ ~ ~ 0.7 1.3
