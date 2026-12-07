##自调用进程
#获取检测
execute as @p[tag=selected,scores={dead=0,ready=1}] run function tasks:group/3_transport_food/check
#提交检测
execute as @a[scores={dead=0,ready=1,groupsurvey=1..,location=-9}] run function tasks:group/3_transport_food/effect/submit
#完成检测
execute if score #task:group groupprogress matches 10.. run function tasks:group/grouptask_finish
execute if score #task:group groupprogress matches 10.. run function tasks:group/3_transport_food/success

#点亮任务点
execute as @e[type=armor_stand,tag=group3,scores={surveyenable=1}] at @s run particle minecraft:electric_spark ~ ~0.1 ~ 0 0 0 0 1 normal @a

#自循环
execute if score manosaba:data taskT matches 1.. if score manosaba:data taskType matches 1 if score manosaba:data taskNum matches 3 run schedule function tasks:group/3_transport_food/detect 5t