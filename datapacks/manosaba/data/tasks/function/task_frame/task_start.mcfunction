##状态set
#任务数+1
execute if score manosaba:data taskC matches 0..3 store result storage task:data task_count short 1 run scoreboard players add manosaba:data taskC 1

#收押时间更新
scoreboard players remove @a[scores={punishTimer=1..}] punishTimer 1

#time:3min --（有效时间-20 - 150，剩下-20为缓冲时间,sec）
scoreboard players set manosaba:data taskT 150
function tasks:task_frame/bossbar/bossbar_set {"total":150}
scoreboard players set manosaba:data stage_taskT 150

#重启任务计时进程
schedule clear tasks:task_frame/task_minus
schedule function tasks:task_frame/task_minus 1s

#分配进程调用
function tasks:task_frame/task_assign

