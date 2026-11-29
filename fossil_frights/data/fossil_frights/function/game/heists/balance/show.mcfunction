scoreboard players add @s ff_balance 0
scoreboard players add @s ff_tablist_text 0
execute if score @s ff_balance matches ..-7 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue80e",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches -6 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue80d",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches -5 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue80c",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches -4 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue80b",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches -3 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue80a",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches -2 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue809",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches -1 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue808",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches 0 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue807",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches 1 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue806",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches 2 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue805",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches 3 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue804",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches 4 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue803",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches 5 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue802",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches 6 run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue801",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
execute if score @s ff_balance matches 7.. run scoreboard players display numberformat @s ff_tablist_text fixed {text:"\ue800",font:"fossil_frights:balance_meter/meter",color:"white",shadow_color:0}
