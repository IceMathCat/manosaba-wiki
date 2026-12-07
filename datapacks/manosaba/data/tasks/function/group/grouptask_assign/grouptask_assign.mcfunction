#任务类型录入
scoreboard players set @a taskType 1
scoreboard players set manosaba:data taskType 1

#随机任务序号
execute store result score manosaba:data taskNum run random value 1..3

#stopsound
stopsound @a
#任务音乐播放
execute if score #task_alive alive matches 6.. as @a[scores={volume=3}] at @s run playsound manosaba:bg_survey ambient @s ~ ~ ~ 0.3
execute if score #task_alive alive matches 6.. as @a[scores={volume=2}] at @s run playsound manosaba:bg_survey ambient @s ~ ~ ~ 0.2
execute if score #task_alive alive matches 6.. as @a[scores={volume=1}] at @s run playsound manosaba:bg_survey ambient @s ~ ~ ~ 0.1

execute if score #task_alive alive matches 1..5 as @a[scores={volume=3}] at @s run playsound manosaba:bg_atrium ambient @s ~ ~ ~ 0.3
execute if score #task_alive alive matches 1..5 as @a[scores={volume=2}] at @s run playsound manosaba:bg_atrium ambient @s ~ ~ ~ 0.2
execute if score #task_alive alive matches 1..5 as @a[scores={volume=1}] at @s run playsound manosaba:bg_atrium ambient @s ~ ~ ~ 0.1

execute as @a[scores={dead=0,ready=1,punishPos=1..}] run function tasks:task_frame/task_flow/notask_record

##调用对应任务
#1
execute if score manosaba:data taskNum matches 1 run function tasks:group/1_collect_drug/group1_start
#2
execute if score manosaba:data taskNum matches 2 run function tasks:group/2_sweep_floor/group2_start
#3
execute if score manosaba:data taskNum matches 3 run function tasks:group/3_transport_food/start