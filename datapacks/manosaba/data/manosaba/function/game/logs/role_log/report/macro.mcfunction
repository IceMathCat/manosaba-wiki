##接受参数 $(num)
#递减
scoreboard players remove manosaba:data alive 1
execute store result storage game:logs_role num int 1 run scoreboard players get manosaba:data alive
#执行
$function manosaba:game/logs/role_log/report/append with storage game:player.$(num)
#循环
execute unless score manosaba:data alive matches ..0 run function manosaba:game/logs/role_log/report/macro with storage game:logs_role