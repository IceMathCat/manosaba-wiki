$execute if entity @a[nbt={UUID:$(UUID),Rotation:$(Rotation),Pos:$(Pos)}] as @s run function supplies:supply_frame/searching_chest/monitor/check/restore
#say macro
execute if score @s general_compute matches ..-1 run return 0

$data modify storage supplies:location_check UUID set from entity @s data.player_chain[$(num)].UUID
$data modify storage supplies:location_check Rotation set from entity @s data.player_chain[$(num)].Rotation
$data modify storage supplies:location_check Pos set from entity @s data.player_chain[$(num)].Pos
execute store result storage supplies:location_check num short 1 run scoreboard players remove @s general_compute 1

function supplies:supply_frame/searching_chest/monitor/check/check_macro with storage supplies:location_check