##调查点重置
tag @s remove surveyP
tag @s remove selected
$execute at @s run particle instant_effect ~ ~0.1 ~ 0 0 0 1 5 normal @a[scores={num=$(num)}]

#希罗饰品完成任务减压力值
$execute as @a[scores={ready=1,dead=0,num=$(num)}] run function plugins:effect/hiro/hiro_remove_witch

##玩家重置
$playsound minecraft:entity.player.levelup master @a[scores={num=$(num)}]
$function tasks:bossbar/bossbar_init_$(num) {"task_name":"完成","color":"green"}
$tag @a[scores={num=$(num)}] remove selected
$tellraw @a[scores={num=$(num)}] {"text":"任务完成","color":"green"}
$scoreboard players set @a[scores={num=$(num)}] taskNum -1
