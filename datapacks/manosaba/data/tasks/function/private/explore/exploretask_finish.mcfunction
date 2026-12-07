tellraw @s {"text":"任务完成","color":"green"}

#希罗饰品完成任务减压力值
function plugins:effect/hiro/hiro_remove_witch

scoreboard players set @s dwitchProg -10
scoreboard players set @s taskNum -1
playsound minecraft:entity.player.levelup master @s
$function tasks:bossbar/bossbar_init_$(num) {"task_name":" 完成 ","color":"green"}