advancement revoke @s only props_tiroaw:defence

execute store result storage props_tiroaw:data num int 1 run scoreboard players get @s num
execute if items entity @s weapon.mainhand crying_obsidian[custom_data={defensive_matrix:1}] run return run function props_tiroaw:effection/defensive_matrix/mainhand with storage props_tiroaw:data
execute if items entity @s weapon.offhand crying_obsidian[custom_data={defensive_matrix:1}] run return run function props_tiroaw:effection/defensive_matrix/offhand with storage props_tiroaw:data