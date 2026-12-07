
##处刑全局记录
#获取案件数
execute store result storage tribunal:execution case int 1.0 run scoreboard players get manosaba:data case
#调用记录组件
execute as @a[scores={ready=1},tag=isExecuting] run function manosaba:framework/tribunal/logs/tribunal_log

#延时调用结束判定
schedule function manosaba:game/game_end/game_end_detect 5s replace

#discover tag (-)
tag @a remove discover

#daylight false
gamerule doDaylightCycle true
#resistance
effect clear @a[scores={ready=1,dead=0}] resistance

#返还玩家魔力
execute as @a[scores={ready=1,dead=0}] run scoreboard players operation @s MP = @s MPsave
#清空玩家魔力存储值
scoreboard players set @a[scores={ready=1,dead=0}] MPsave 0

#魔力值自然恢复开启
function manosaba:framework/players/mp/regeneration
#开启越狱进度显示
schedule function manosaba:game/exitprog/exitprog_display_start 10s

#score
scoreboard players set manosaba:data judging 0
scoreboard players set manosaba:data judge_start 0
scoreboard players set manosaba:data isExecuting 0
scoreboard players set manosaba:data finalvote 0
scoreboard players set @a[scores={ready=1,dead=0}] voteMS 0
#dead->2
scoreboard players set @a[tag=executed] dead 1
#team join
team join Dead @a[tag=executed]
#tag (-)
tag @a remove executed
 
##if 处于任务中
#继续计时
execute run function tasks:task_frame/task_minus

#玩家名称隐藏
function manosaba:framework/tribunal/nametag_invisible

#显示积分榜
bossbar set task1 visible true
bossbar set task2 visible true 
bossbar set task3 visible true
bossbar set task4 visible true
bossbar set task5 visible true
bossbar set task6 visible true
bossbar set task7 visible true
bossbar set task8 visible true
bossbar set task9 visible true
bossbar set task10 visible true
bossbar set task11 visible true
bossbar set task12 visible true
bossbar set task13 visible true
bossbar set task14 visible true
bossbar set task15 visible true
bossbar set task16 visible true
bossbar set task17 visible true
bossbar set task18 visible true
bossbar set task19 visible true
bossbar set task20 visible true
bossbar set taskgroup visible true
bossbar set task_special visible true

#发言道具槽位替换
item replace entity @a[scores={ready=1,dead=0}] hotbar.4 with air
scoreboard players set manosaba:data canSpeech 0

##传送牢房组件
function manosaba:game/teleport/prison_tele_start
#传送观察者
tp @a[gamemode=spectator] 439 -11 532 facing 439 -11 533

##收押人员回传
execute as @a[scores={ready=1,dead=0,punishPos=0..}] run function tasks:back_prison/punish/rearrest

##蒲公英生成
execute if entity @e[type=armor_stand,tag=dandelion] run schedule function supplies:type/special/dandelion_summon 10s replace

#常加载区块
function manosaba:game/tickingarea/all_forceload

#审判台复位
function manosaba:framework/tribunal/execution/anim/default/frames/default_1
