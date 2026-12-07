#say unlock
$data modify entity @s Items append from entity @s data.Items[$(unlocking)]

$execute if data entity @s {data:{total:$(unlocking)}} run return run function supplies:supply_frame/searching_chest/update/finish

$scoreboard players set @s general_compute $(unlocking)
execute store result storage supplies:data num short 1 run scoreboard players add @s general_compute 1
data modify entity @s data.unlocking set from storage supplies:data num