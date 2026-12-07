##bossbar
function tasks:task_frame/bossbar/bossbar_cast with storage task:bossbar

##任务结束
execute if score manosaba:data taskT matches 0 if score manosaba:data taskC matches ..3 run function tasks:task_frame/task_end
execute if score manosaba:data taskT matches 0 if score manosaba:data taskC matches 4 run function tasks:back_prison/back_end

##recycle
#自调用(time=-20时结束)
execute if score manosaba:data taskT matches -19.. if score manosaba:data judging matches 0 run schedule function tasks:task_frame/task_minus 1s

#minus (-)
scoreboard players remove manosaba:data taskT 1
execute if score manosaba:data stage_taskT matches 1.. run scoreboard players remove manosaba:data stage_taskT 1

##下一任务检定
execute if score manosaba:data taskT matches -21 if score manosaba:data taskC matches 0..3 run function tasks:task_frame/task_start