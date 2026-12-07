#更新进度
scoreboard players set manosaba:data taskC 0
execute store result storage task:data day short 1 run scoreboard players add manosaba:data day 1
execute as @a[scores={ready=1,dead=0}] run function tasks:task_frame/task_flow/day_record
function tasks:task_frame/task_start

#击杀奖励
scoreboard players operation manosaba:data exitProg -= kill_reward exitProg
scoreboard players set kill_reward exitProg 0

#补给奖励系数更新
function supplies:supply_frame/supply_count/count_update

#越狱进度奖励系数更新
function tasks:task_frame/exitprog/set with storage manosaba:data

#nnkrifle
scoreboard players add @a[scores={nnkRifleMagazine=0..5}] nnkRifleMagazine 1