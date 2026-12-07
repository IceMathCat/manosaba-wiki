##自调用进程
#检查
execute as @p[tag=selected,scores={taskType=2,taskNum=4,dead=0,ready=1}] at @s run function tasks:private/survey/4_clear_showerroom/survey4_check

##点亮任务点
execute as @e[type=armor_stand,tag=survey4,scores={surveyenable=1}] at @s run particle minecraft:electric_spark ~ ~0.1 ~ 0 0 0 0 1 normal @a[scores={taskType=2,taskNum=4}]

#自循环(防止重复调用)
schedule clear tasks:private/survey/4_clear_showerroom/survey4_detect
execute if score manosaba:data taskT matches 0.. if entity @a[scores={taskType=2,taskNum=4,ready=1,dead=0}] run schedule function tasks:private/survey/4_clear_showerroom/survey4_detect 5t