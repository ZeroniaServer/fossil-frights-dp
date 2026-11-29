execute store result score #defrost_stack ff_dummy if items entity @s weapon.offhand *[custom_data~{itemID:"fire_tablet"}]
execute if score #defrost_stack ff_dummy matches 2.. run function fossil_frights:tasks/hard/defrost_timeline/split_offhand
item modify entity @s weapon.offhand fossil_frights:items/fire_tablet/defrost_damage
execute if score $defrost_count ff_task_state matches 15 store result score #defrost_consumed ff_dummy run clear @s *[custom_data~{itemID:"fire_tablet",ff_defrost_used:true}] 1
execute if score $defrost_count ff_task_state matches 15 if score #defrost_consumed ff_dummy matches 0 run item modify entity @s weapon.offhand fossil_frights:deduct_1
execute if score $defrost_count ff_task_state matches 15 run playsound minecraft:entity.item.break player @s ~ ~ ~ 1 1
