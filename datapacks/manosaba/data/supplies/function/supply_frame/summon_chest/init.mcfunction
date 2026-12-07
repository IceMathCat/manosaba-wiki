
data modify block 1029 42 999 Items set value []
execute store result score supplies:data general_random run random value 2..6
execute store result storage supplies:data slot short 1 run scoreboard players set supplies:data general_compute 0

function supplies:type/2_storage_room/random

function supplies:supply_frame/summon_chest/random_macro with storage supplies:data

execute positioned ~ ~ ~ summon chest_minecart run function supplies:supply_frame/summon_chest/transmit with storage supplies:data
