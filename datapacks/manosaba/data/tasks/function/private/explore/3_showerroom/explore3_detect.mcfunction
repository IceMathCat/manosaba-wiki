##自调用进程
#条件
execute as @a[scores={taskType=3,taskNum=3,dead=0,ready=1}] at @s if block ~ ~ ~ jungle_pressure_plate run scoreboard players add @s exploreAdvance 1
execute as @a[scores={taskType=3,taskNum=3,exploreAdvance=40..,dead=0,ready=1}] run function tasks:private/explore/exploretask_success {"posZ":1002}
#自循环
schedule clear tasks:private/explore/3_showerroom/explore3_detect
execute if score manosaba:data taskT matches 0.. if entity @a[scores={taskType=3,taskNum=3,ready=1,dead=0}] run schedule function tasks:private/explore/3_showerroom/explore3_detect 5t
