rotate @s ~ ~
data modify storage fossil_frights:skeleton_fright marker_entity_data set from entity @s {}
kill @s
data modify storage fossil_frights:skeleton_fright entity_data.Motion set from storage fossil_frights:skeleton_fright marker_entity_data.Pos
data modify storage fossil_frights:skeleton_fright entity_data.Rotation set from storage fossil_frights:skeleton_fright marker_entity_data.Rotation
data remove storage fossil_frights:skeleton_fright marker_entity_data
