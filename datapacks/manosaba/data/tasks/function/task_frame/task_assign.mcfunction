#人数计算
scoreboard players set #task_alive alive 0
execute as @a[scores={ready=1,dead=0}] run scoreboard players add #task_alive alive 1

#taskType reset
scoreboard players set manosaba:data taskType 0

#首日任务
execute if score manosaba:data day matches 1 if score manosaba:data taskC matches 1 if block 1036 42 1009 minecraft:lever[powered=false] run function tasks:frist_day_task/frist_task_start
execute if score manosaba:data day matches 1 if score manosaba:data taskC matches 1 if block 1036 42 1009 minecraft:lever[powered=false] run return 0

execute if score manosaba:data day matches 1 if score manosaba:data taskC matches 1 if block 1036 42 1009 minecraft:lever[powered=true] run function manosaba:framework/players/mp/regeneration
execute if score manosaba:data day matches 1 if score manosaba:data taskC matches 1 if block 1036 42 1009 minecraft:lever[powered=true] run schedule function manosaba:game/exitprog/exitprog_display_start 30s

#返回监狱
execute if score manosaba:data taskC matches 4 run function tasks:back_prison/back_start
execute if score manosaba:data taskC matches 4 run return 0

##任务判定
execute store result score manosaba:data GTaskJ run random value 0..100
#scoreboard players set manosaba:data GTaskJ 91
#scoreboard players set manosaba:data GTaskJ 71

##集体任务判定（10%）
execute if score manosaba:data GTaskJ matches 91..100 run function tasks:group/grouptask_assign/grouptask_assign
execute if score manosaba:data GTaskJ matches 91..100 run return 0

##小组任务判定（20%）

##个人任务判定
#任务类型录入
execute as @a[scores={ready=1,dead=0,punishPos=0}] store result score @s taskType run random value 2..3
scoreboard players set manosaba:data taskType 2


#循环数重置
scoreboard players set manosaba:data iTask 0

#stopsound
stopsound @a

#任务音乐播放
execute unless score manosaba:data judging matches 1 if score #task_alive alive matches 6.. as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:bg_daily ambient @s ~ ~ ~ 0.3
execute unless score manosaba:data judging matches 1 if score #task_alive alive matches 6.. as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:bg_daily ambient @s ~ ~ ~ 0.2
execute unless score manosaba:data judging matches 1 if score #task_alive alive matches 6.. as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:bg_daily ambient @s ~ ~ ~ 0.1

execute unless score manosaba:data judging matches 1 if score #task_alive alive matches 1..5 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:bg_emptiness ambient @s ~ ~ ~ 0.3
execute unless score manosaba:data judging matches 1 if score #task_alive alive matches 1..5 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:bg_emptiness ambient @s ~ ~ ~ 0.2
execute unless score manosaba:data judging matches 1 if score #task_alive alive matches 1..5 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:bg_emptiness ambient @s ~ ~ ~ 0.1

#对应分配进程
function tasks:private/privatetask_assign/privatetask_assign