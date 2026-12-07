##自调用进程
#条件
execute as @a[scores={taskType=3,taskNum=14,location=-6,dead=0,ready=1}] at @s run scoreboard players add @s exploreAdvance 1
execute as @a[scores={taskType=3,taskNum=14,exploreAdvance=160..,dead=0,ready=1}] run function tasks:private/explore/exploretask_success {"posZ":1013}
#自循环
schedule clear tasks:private/explore/14_infirmary/explore14_detect
execute if score manosaba:data taskT matches 0.. if entity @a[scores={taskType=3,taskNum=14,ready=1,dead=0}] run schedule function tasks:private/explore/14_infirmary/explore14_detect 5t
