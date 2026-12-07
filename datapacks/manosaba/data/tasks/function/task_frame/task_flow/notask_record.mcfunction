

data modify storage task:data message set value [{text:"失去联系..\n",color:red}]
execute store result storage task:data num int 1 run scoreboard players get @s num
function tasks:task_frame/task_flow/record with storage task:data