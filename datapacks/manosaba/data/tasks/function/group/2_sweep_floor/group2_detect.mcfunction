##自调用进程
#条件
execute as @p[tag=selected,scores={dead=0,ready=1}] run function tasks:group/2_sweep_floor/group2_check

#完成检测
execute if score #task:group groupprogress matches 20.. run function tasks:group/grouptask_finish
execute if score #task:group groupprogress matches 20.. run function tasks:group/2_sweep_floor/group2_success

#点亮任务点
execute as @e[type=armor_stand,tag=group2,scores={surveyenable=1}] at @s run particle minecraft:electric_spark ~ ~0.1 ~ 0 0 0 0 1 normal @a

#自循环
execute if score manosaba:data taskT matches 1.. if score manosaba:data taskType matches 1 if score manosaba:data taskNum matches 2 run schedule function tasks:group/2_sweep_floor/group2_detect 5t