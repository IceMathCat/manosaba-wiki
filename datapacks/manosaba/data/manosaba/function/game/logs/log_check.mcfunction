#播报
tellraw @a [{text:">>>",color:gold,bold:true},{text:"本局复盘",color:yellow,bold:true},{text:"<<<",color:gold,bold:true}]

function manosaba:game/logs/log_report with storage game:logs

schedule function manosaba:game/logs/role_log/report/start 1t

data modify storage game:logs last_logs set from storage game:logs logs
execute store result storage game:logs last_log_Num int 1 run scoreboard players get manosaba:data logNum