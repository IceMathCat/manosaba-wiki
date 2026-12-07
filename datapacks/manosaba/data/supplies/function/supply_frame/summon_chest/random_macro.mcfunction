$item replace block 1029 42 999 container.$(slot) from block 1029 41 $(posZ) container.$(item_num)

say macro
execute if score supplies:data general_random <= supplies:data general_compute run return 0

execute store result storage supplies:data slot short 1 run scoreboard players add supplies:data general_compute 1
function supplies:type/2_storage_room/random
function supplies:supply_frame/summon_chest/random_macro with storage supplies:data
