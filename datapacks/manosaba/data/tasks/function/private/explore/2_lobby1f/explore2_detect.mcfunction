##自调用进程
#条件
scoreboard players add @a[scores={taskType=3,taskNum=2,location=-1,dead=0,ready=1}] exploreAdvance 1
execute as @a[scores={taskType=3,taskNum=2,exploreAdvance=80..,dead=0,ready=1}] run function tasks:private/explore/exploretask_success {"posZ":1001}
#自循环
schedule clear tasks:private/explore/2_lobby1f/explore2_detect
execute if score manosaba:data taskT matches 0.. if entity @a[scores={taskType=3,taskNum=2,ready=1,dead=0}] run schedule function tasks:private/explore/2_lobby1f/explore2_detect 5t
