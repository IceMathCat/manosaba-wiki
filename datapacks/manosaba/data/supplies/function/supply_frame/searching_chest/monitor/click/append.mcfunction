#say 1

execute if entity @s[tag=!active] run return run function supplies:supply_frame/searching_chest/monitor/click/activate
execute store result score @s general_compute run data get entity @s data.player_num
execute store result storage supplies:location_check num short 1 run scoreboard players remove @s general_compute 1
data modify storage supplies:location_check UUID set from entity @s data.player_chain[-1].UUID

function supplies:supply_frame/searching_chest/monitor/click/repeat_check with storage supplies:location_check

execute unless entity @a[tag=just_open_chest] run return fail

data modify entity @s data.player_chain append from storage supplies:location_data
execute store result score @s general_compute run data get entity @s data.player_num
execute store result storage supplies:location_check num short 1 run scoreboard players add @s general_compute 1
data modify entity @s data.player_num set from storage supplies:location_check num