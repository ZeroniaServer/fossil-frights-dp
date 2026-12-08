$execute unless score @s ff_heist_key_stolen_this_punch matches 1 store success score @s ff_heist_key_stolen_this_punch run item replace entity @s fossil_frights:game/heists/first_empty_inventory with minecraft:paper[minecraft:item_model="fossil_frights:items/frights/key/key",minecraft:item_name={translate:'ff.item.guard_key',color:'yellow'},minecraft:custom_data={itemID:"key",guard_key_id:$(id),ff_prevent_drop:true}] 1
execute if score @s ff_heist_key_stolen_this_punch matches 1 run return 1
return 0
