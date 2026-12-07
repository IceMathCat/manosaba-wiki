#调试信息
# tellraw @a [{text:"[debug]  触发处刑:"},{"selector":"@a[scores={voteMS=2}]"}]

scoreboard players set manosaba:data canSpeech 0

#canSkip -> 0
scoreboard players set manosaba:data canSkip 0
#skip prop clear
execute as @a[scores={ready=1,dead=0}] run function manosaba:interactive_props/regive/map

#magnify replace
execute as @a[scores={ready=1,dead=0}] run function manosaba:interactive_props/give/magnify

#finalvote->0
scoreboard players set manosaba:data finalvote 0

#time->0
scoreboard players set manosaba:data debateT 1
scoreboard players set manosaba:data judge2T 1
scoreboard players set manosaba:data organizeT 1
scoreboard players set manosaba:data inferT 1
scoreboard players set manosaba:data refuteT 1
scoreboard players set manosaba:data derivateT 1

#随机装置
function manosaba:framework/tribunal/execution/equipments/equipment_random
#处刑状态
scoreboard players set manosaba:data isExecuting 1
#环节时间
scoreboard players set manosaba:data executeT 55

#tag +
tag @r[scores={ready=1,dead=0},tag=executed] add isExecuting

#schedule clear
schedule clear manosaba:framework/tribunal/debate/debate_start
schedule clear manosaba:interactive_props/give/interrupt
schedule clear manosaba:interactive_props/give/speech

#进程自调用启动
function manosaba:framework/tribunal/execution/execution_progress