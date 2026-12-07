##自调用进程
#条件
execute as @a[scores={taskType=3,taskNum=10,location=-13,dead=0,ready=1}] at @s run scoreboard players add @s exploreAdvance 1
execute as @a[scores={taskType=3,taskNum=10,exploreAdvance=80..,dead=0,ready=1}] run function tasks:private/explore/exploretask_success {"posZ":1009}
#自循环
schedule clear tasks:private/explore/10_playroom/explore10_detect
execute if score manosaba:data taskT matches 0.. if entity @a[scores={taskType=3,taskNum=10,ready=1,dead=0}] run schedule function tasks:private/explore/10_playroom/explore10_detect 5t
