#say check

data modify entity @s data.restore_player_chain set value []
scoreboard players set @s general_sum -1

execute store result score @s general_compute run data get entity @s data.player_num
execute store result storage supplies:location_check num short 1 run scoreboard players remove @s general_compute 1

data modify storage supplies:location_check UUID set from entity @s data.player_chain[-1].UUID
data modify storage supplies:location_check Rotation set from entity @s data.player_chain[-1].Rotation
data modify storage supplies:location_check Pos set from entity @s data.player_chain[-1].Pos

function supplies:supply_frame/searching_chest/monitor/check/check_macro with storage supplies:location_check

data modify entity @s data.player_chain set from entity @s data.restore_player_chain
execute store result storage supplies:location_check num short 1 run scoreboard players get @s general_sum
data modify entity @s data.player_num set from storage supplies:location_check num