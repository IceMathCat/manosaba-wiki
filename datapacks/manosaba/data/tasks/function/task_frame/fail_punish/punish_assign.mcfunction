
execute store result score @s general_random run random value 1..100

execute if score @s general_random matches 1..40 run return run execute store result score @s dwitchProg run random value 1..10

execute if score @s general_random matches 41..50 run return run function tasks:task_frame/fail_punish/clear/slot_get

execute if score @s general_random matches 51..60 run return run function props_tiroaw:api/health_operation/data_get {"data":-1}

execute if score @s general_random matches 61..80 run return run damage @s 2 starve

execute if score @s general_random matches 81..90 run return run effect give @s weakness 180 1 true 

execute if score @s general_random matches 91..100 run return run effect give @s slowness 180 1 true 
