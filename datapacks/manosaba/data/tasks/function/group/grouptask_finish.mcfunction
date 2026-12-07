##重置任务点
tag @e[type=armor_stand,tag=groupP] remove groupP
scoreboard players set manosaba:data taskNum -1
scoreboard players set @a taskNum -1

##bossbar更新
function tasks:bossbar/bossbar_init_group {"task_name":"完成","color":"green"}

##玩家
tellraw @a {"text":"任务完成","color":"green"}
execute as @a at @s run playsound entity.player.levelup master @s ~ ~ ~

#希罗饰品完成任务减压力值
execute as @a[scores={ready=1,dead=0}] run function plugins:effect/hiro/hiro_remove_witch
