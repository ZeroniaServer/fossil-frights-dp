advancement revoke @s only fossil_frights:items/key/click
execute if predicate fossil_frights:game_state/heist_mode_active run scoreboard players reset @s ff_key_cooldown
execute if score @s ff_key_cooldown matches 1.. run return 0
execute unless items entity @s weapon.* *[custom_data~{ff_key:{}}] run return 0

execute if items entity @s weapon.mainhand *[custom_data~{ff_key:{}}] run swing @s mainhand
execute unless items entity @s weapon.mainhand *[custom_data~{ff_key:{}}] run swing @s offhand

execute if items entity @s weapon.mainhand *[custom_data~{ff_key:{}}] store success score #post_use_cooldown ff_dummy if items entity @s weapon.mainhand *[custom_data~{ff_key:{post_use:"cooldown"}}]
execute unless items entity @s weapon.mainhand *[custom_data~{ff_key:{}}] store success score #post_use_cooldown ff_dummy if items entity @s weapon.offhand *[custom_data~{ff_key:{post_use:"cooldown"}}]
execute if items entity @s weapon.mainhand *[custom_data~{ff_key:{}}] store success score #post_use_deplete ff_dummy if items entity @s weapon.mainhand *[custom_data~{ff_key:{post_use:"deplete"}}]
execute unless items entity @s weapon.mainhand *[custom_data~{ff_key:{}}] store success score #post_use_deplete ff_dummy if items entity @s weapon.offhand *[custom_data~{ff_key:{post_use:"deplete"}}]

tag @s add ff_key_lock_clicked_player

execute at @e[type=minecraft:interaction,tag=ff_lock_click,sort=nearest,limit=1,distance=..3] positioned ~ ~-0.25 ~ if entity @e[type=minecraft:item_display,tag=ff_key_anim,distance=..1.25,limit=1] run return 0
scoreboard players set @s ff_lock_look 0
execute at @e[type=minecraft:interaction,tag=ff_lock_click,sort=nearest,limit=1,distance=..3] positioned ~ ~-0.25 ~ run function fossil_frights:key/anim_from_click
execute if score @s ff_lock_look matches 1 run playsound fossil_frights:animations.key master @s ~ ~ ~ 1 1
scoreboard players set @s ff_scan 6
execute unless score @s ff_lock_look matches 1 anchored eyes positioned ^ ^ ^0.5 run function fossil_frights:key/anim_raycast
execute if score @s ff_lock_look matches 1 run function fossil_frights:player/actionbar/show/generic/key.unlocking
execute if score @s ff_lock_look matches 1 if score #post_use_deplete ff_dummy matches 1 run function fossil_frights:items/key/deplete
execute if score @s ff_lock_look matches 1 if score #post_use_cooldown ff_dummy matches 1 run function fossil_frights:items/key/cooldown/start

tag @s remove ff_key_lock_clicked_player
