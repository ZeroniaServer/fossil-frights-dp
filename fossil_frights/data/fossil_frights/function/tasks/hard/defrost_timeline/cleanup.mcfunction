function fossil_frights:tasks/hard/defrost_timeline/restore_tablets
scoreboard players set $defrost_count ff_task_state 0
scoreboard players set $defrost_hadean ff_task_state 0
scoreboard players display numberformat $defrost_hadean ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_archean ff_task_state 0
scoreboard players display numberformat $defrost_archean ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_proterozoic ff_task_state 0
scoreboard players display numberformat $defrost_proterozoic ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_cambrian ff_task_state 0
scoreboard players display numberformat $defrost_cambrian ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_ordovician ff_task_state 0
scoreboard players display numberformat $defrost_ordovician ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_silurian ff_task_state 0
scoreboard players display numberformat $defrost_silurian ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_devonian ff_task_state 0
scoreboard players display numberformat $defrost_devonian ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_carboniferous ff_task_state 0
scoreboard players display numberformat $defrost_carboniferous ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_permian ff_task_state 0
scoreboard players display numberformat $defrost_permian ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_triassic ff_task_state 0
scoreboard players display numberformat $defrost_triassic ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_jurassic ff_task_state 0
scoreboard players display numberformat $defrost_jurassic ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_cretaceous ff_task_state 0
scoreboard players display numberformat $defrost_cretaceous ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_paleogene ff_task_state 0
scoreboard players display numberformat $defrost_paleogene ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_neogene ff_task_state 0
scoreboard players display numberformat $defrost_neogene ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players set $defrost_quaternary ff_task_state 0
scoreboard players display numberformat $defrost_quaternary ff_task_state fixed {text:"",font:"fossil_frights:actionbar/defrost_timeline",color:"white"}
scoreboard players reset @a ff_actionbar_manager.slot.defrost_timeline
tag @a remove ff_defrost_timeline_display
