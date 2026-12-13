execute if score $heist_elapsed ff_heist matches ..600 run advancement grant @a[tag=ff_heist_capture_credit_recipient,limit=1] only fossil_frights:02_achievements/heists_quick_hands
$scoreboard players operation #capture_value ff_heist_loot_value = $(key) ff_heist_loot_value
scoreboard players operation @a[tag=ff_heist_capture_credit_recipient,limit=1] ff_heist_loot_captured_round += #capture_value ff_heist_loot_value
$scoreboard players operation $heist_loot ff_heist += $(key) ff_heist_loot_value
$scoreboard players set $(key) ff_heist_loot_state 3
function fossil_frights:game/heists/loot/reorder
function fossil_frights:game/heists/loot/render
execute as @a[predicate=fossil_frights:player/team/guard,gamemode=!spectator] run scoreboard players operation @s ff_heist_reward = #capture_value ff_heist_loot_value
execute as @a[predicate=fossil_frights:player/team/thief,gamemode=!spectator] run scoreboard players operation @s ff_heist_reward = #capture_value ff_heist_loot_value
execute as @a[gamemode=spectator,tag=!ff_tutorial] run scoreboard players operation @s ff_heist_reward = #capture_value ff_heist_loot_value
execute as @a[predicate=fossil_frights:player/team/thief,gamemode=!spectator] run scoreboard players set @s ff_msg_cooldown 20
function fossil_frights:game/heists/loot/capture/announce
execute as @a[predicate=fossil_frights:player/team/guard,gamemode=!spectator] at @s run playsound fossil_frights:heists.loot_capture master @s ~ ~ ~ 0.95 1
execute as @a[predicate=fossil_frights:player/team/thief,gamemode=!spectator] at @s run playsound fossil_frights:heists.loot_capture master @s ~ ~ ~ 0.95 1
execute as @a[gamemode=spectator,tag=!ff_tutorial] at @s run playsound fossil_frights:heists.loot_capture master @s ~ ~ ~ 0.95 1
particle minecraft:poof ~ ~0.1 ~ 0.08 0.08 0.08 0.03 8 force
tag @a remove ff_heist_capture_credit_recipient

data modify storage fossil_frights:heists_loot_capture text_component set value {selector:"@s",insertion:"",hover_event:{action:"show_text",value:""}}
data modify storage fossil_frights:heists_loot_capture text_component.insertion set from entity @s Item.components.minecraft:custom_data.itemID
scoreboard players display numberformat #item_name ff_dummy fixed {storage:"fossil_frights:heists_loot_capture",nbt:"text_component",interpret:true}
data remove storage fossil_frights:heists_loot_capture text_component
execute on origin run tellraw @a {translate:"ff.messages.capture",color:"red",with:[{text:"",extra:[{selector:"@s",color:"red"},{text:" captured ",color:"gray"},{score:{name:"#item_name",objective:"ff_dummy"},color:"white"},{text:" for ",color:"gray"},{text:"$",color:"yellow"},{score:{name:"#capture_value",objective:"ff_heist_loot_value"},color:"yellow"}]}]}

item modify entity @s contents fossil_frights:deduct_1
execute if items entity @s contents *[count~{min:1}] run function fossil_frights:items/dropped_items/util/set_guard_pickup_delay
execute if predicate fossil_frights:game_state/duel_mode_active if score $heist_duel_round ff_game_state matches 2 unless score $duel_lead_announced ff_game_state matches 1 if score $heist_loot ff_heist > $duel_round_one ff_game_state run function fossil_frights:game/heists/duel_lead
execute if score $heist_loot ff_heist >= #heist_goal ff_heist unless score $victory_complete ff_game_state matches 1 run function fossil_frights:game/heists/end/thieves_win
