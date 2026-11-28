setblock 21 104 42 minecraft:chorus_plant[down=true,east=true] strict

execute positioned 21.19 104.01 42.19 as @e[type=minecraft:player,gamemode=!spectator,dx=0] positioned 22.00 104.8125 42.8125 positioned ~-1 ~-1 ~-1 if entity @s[dx=0] at @s run tp ~ 104.8125 ~
