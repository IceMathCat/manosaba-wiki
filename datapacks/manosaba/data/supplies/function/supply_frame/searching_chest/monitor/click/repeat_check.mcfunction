
$execute as @a[tag=just_open_chest] if entity @s[nbt={UUID:$(UUID)}] run return run tag @s remove just_open_chest

execute if score @s general_compute matches ..-1 run return 0

$data modify storage supplies:location_check UUID set from entity @s data.player_chain[$(num)].UUID
execute store result storage supplies:location_check num short 1 run scoreboard players remove @s general_compute 1

function supplies:supply_frame/searching_chest/monitor/click/repeat_check with storage supplies:location_check