execute unless score #tick.ready ff_global matches 1 if function fossil_frights:tick/check_all_chunks_fully_loaded run scoreboard players set #tick.ready ff_global 1
execute unless score #tick.ready ff_global matches 1 run function fossil_frights:tick/mark_forceloaded_chunks
