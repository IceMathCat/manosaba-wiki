##审判庭全局记录

#获取玩家num
execute store result storage tribunal:execution num int 1.0 run scoreboard players get @s num

#nameget
function manosaba:framework/tribunal/logs/tribunal_nameget with storage tribunal:execution

#log append
function manosaba:framework/tribunal/logs/tribunal_log_append with storage tribunal:execution

#temp tag (-)
tag @s remove isExecuting