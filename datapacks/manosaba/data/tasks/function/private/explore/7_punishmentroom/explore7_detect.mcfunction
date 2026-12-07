##自调用进程
#条件
execute as @a[scores={taskType=3,taskNum=7,location=-17,dead=0,ready=1}] at @s run scoreboard players add @s exploreAdvance 1
execute as @a[scores={taskType=3,taskNum=7,exploreAdvance=80..,dead=0,ready=1}] run function tasks:private/explore/exploretask_success {"posZ":1006}
#自循环
schedule clear tasks:private/explore/7_punishmentroom/explore7_detect
execute if score manosaba:data taskT matches 0.. if entity @a[scores={taskType=3,taskNum=7,ready=1,dead=0}] run schedule function tasks:private/explore/7_punishmentroom/explore7_detect 5t
