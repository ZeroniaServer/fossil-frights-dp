execute unless score $loot_ice_sculpture ff_heist_loot_state matches 1 run return 0
scoreboard players set $loot_ice_sculpture ff_heist_loot_state 2
scoreboard players set $loot_ice_sculpture ff_heist_flash 1
function fossil_frights:game/heists/loot/steal_alert_common_uncommon
