function fossil_frights:items/plushies/clear_items
execute if entity @s[tag=obtained_plesiosaur_plushie] run function fossil_frights:items/plushies/grant/plesiosaur
execute if entity @s[tag=obtained_velociraptor_plushie] run function fossil_frights:items/plushies/grant/velociraptor
execute if entity @s[tag=obtained_trike_plushie] run function fossil_frights:items/plushies/grant/trike
execute if entity @s[tag=obtained_t_rex_plushie] run function fossil_frights:items/plushies/grant/t_rex
execute if entity @s[tag=obtained_gold_t_rex_plushie] run function fossil_frights:items/plushies/grant/golden_t_rex
execute if entity @s[tag=obtained_pterodactyl_plushie] run function fossil_frights:items/plushies/grant/pterodactyl
execute if entity @s[tag=obtained_sniffer_plushie] run function fossil_frights:items/plushies/grant/sniffer

clear @s *[minecraft:custom_data~{itemID:"creator_hoverboard"}]
execute if predicate fossil_frights:player/is_creator unless predicate fossil_frights:world/is_realms run function fossil_frights:items/creator_hoverboard/give
