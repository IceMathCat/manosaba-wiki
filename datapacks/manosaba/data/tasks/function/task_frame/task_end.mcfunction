##单次任务结束 -- when taskT=20
##bossbar
function tasks:bossbar/task_bossbar_reset

##狼刀解锁
execute if score manosaba:data day matches 1 \
if score manosaba:data taskC matches 2 \
as @a[scores={dead=0,role=3}] run function props_myc:effection/unique/ceremonial/ceremonial_unlock

#关押人员释放
execute as @a[scores={punishTimer=0,punishPos=1..}] run function tasks:back_prison/punish/release_person

##scores
#datakeeper
scoreboard players set manosaba:data taskNum 0
scoreboard players set manosaba:data taskType 0
scoreboard players set manosaba:data isTasking 0
scoreboard players set manosaba:data GTaskJ 0

#希罗饰品没完成任务加压力效果
execute as @a[scores={ready=1,dead=0,taskT=0,taskNum=1..}] run function plugins:effect/hiro/hiro_add_witch

#任务点
tag @e[type=armor_stand,tag=surveyP] remove surveyP
tag @e[type=armor_stand,tag=selected] remove selected
tag @a remove selected

#补给系统出率上升
execute if score manosaba:data day matches 2.. if score #supplies:frame supply_level matches ..39 run scoreboard players add #supplies:frame supply_level 4

##player
#fail punish

tellraw @a[scores={taskNum=1..}] {"text":"任务失败","color":"red"}
execute as @a[scores={taskNum=1..,role=1}] unless score @s punishPos matches 1.. run function tasks:task_frame/fail_punish/punish_assign
execute as @a[scores={taskNum=1..}] run function tasks:task_frame/task_flow/unfinish_record
execute as @a[scores={taskNum=-1}] run function tasks:task_frame/task_flow/finish_record

scoreboard players set @a taskNum 0
scoreboard players set @a taskType 0
