execute unless score $defrost_timeline_done ff_task_state matches 0 run return 0
execute if score $defrost_hadean ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/hadean run function fossil_frights:tasks/hard/defrost_timeline/visit_hadean
execute if score $defrost_archean ff_task_state matches 0 positioned -23 104 20 if entity @s[distance=..5] positioned as @s if predicate fossil_frights:location/defrost_timeline_height run function fossil_frights:tasks/hard/defrost_timeline/visit_archean
execute if score $defrost_proterozoic ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/proterozoic run function fossil_frights:tasks/hard/defrost_timeline/visit_proterozoic
execute if score $defrost_cambrian ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/cambrian run function fossil_frights:tasks/hard/defrost_timeline/visit_cambrian
execute if score $defrost_ordovician ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/ordovician run function fossil_frights:tasks/hard/defrost_timeline/visit_ordovician
execute if score $defrost_silurian ff_task_state matches 0 positioned -7 104 49 if entity @s[distance=..6] positioned as @s if predicate fossil_frights:location/defrost_timeline_height run function fossil_frights:tasks/hard/defrost_timeline/visit_silurian
execute if score $defrost_devonian ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/devonian run function fossil_frights:tasks/hard/defrost_timeline/visit_devonian
execute if score $defrost_carboniferous ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/carboniferous run function fossil_frights:tasks/hard/defrost_timeline/visit_carboniferous
execute if score $defrost_permian ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/permian run function fossil_frights:tasks/hard/defrost_timeline/visit_permian
execute if score $defrost_triassic ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/triassic run function fossil_frights:tasks/hard/defrost_timeline/visit_triassic
execute if score $defrost_jurassic ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/jurassic run function fossil_frights:tasks/hard/defrost_timeline/visit_jurassic
execute if score $defrost_cretaceous ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/cretaceous run function fossil_frights:tasks/hard/defrost_timeline/visit_cretaceous
execute if score $defrost_paleogene ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/paleogene run function fossil_frights:tasks/hard/defrost_timeline/visit_paleogene
execute if score $defrost_neogene ff_task_state matches 0 positioned 26 104 20 if entity @s[distance=..5] positioned as @s if predicate fossil_frights:location/defrost_timeline_height run function fossil_frights:tasks/hard/defrost_timeline/visit_neogene
execute if score $defrost_quaternary ff_task_state matches 0 if predicate fossil_frights:location/room/floor_3/timeline/exhibit/quaternary run function fossil_frights:tasks/hard/defrost_timeline/visit_quaternary
execute if score $defrost_count ff_task_state matches 15 run return run function fossil_frights:tasks/hard/defrost_timeline/complete
execute unless score @s ff_actionbar_manager.slot.defrost_timeline matches 1.. run tag @s remove ff_defrost_timeline_display
execute unless entity @s[tag=ff_defrost_timeline_display] run function fossil_frights:tasks/hard/defrost_timeline/show_actionbar
scoreboard players set @s ff_actionbar_manager.slot.defrost_timeline 2
