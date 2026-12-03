data modify storage fossil_frights:ice_sculpture_salt entity_data.Pos set from entity @s Pos

data modify storage fossil_frights:ice_sculpture_salt x set from storage fossil_frights:ice_sculpture_salt entity_data.Pos[0]
data modify storage fossil_frights:ice_sculpture_salt y set from storage fossil_frights:ice_sculpture_salt entity_data.Pos[1]
data modify storage fossil_frights:ice_sculpture_salt z set from storage fossil_frights:ice_sculpture_salt entity_data.Pos[2]

kill @s
