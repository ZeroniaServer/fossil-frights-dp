execute unless predicate fossil_frights:game_state/game_mode/heists run return 0
execute unless score $heist_round_active ff_game_state matches 1 run return 0
function fossil_frights:locator_bar/markers/sync_loot
