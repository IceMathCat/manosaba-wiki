data modify storage task:data message set value [{text:" 已完成\n",color:green}]
execute store result storage task:data num int 1 run scoreboard players get @s num
function tasks:task_frame/task_flow/reseult_record with storage task:data
