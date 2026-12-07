#任务录入
scoreboard players set @a taskType 5
scoreboard players set manosaba:data taskType 5

##bossbar
#传参
function tasks:bossbar/bossbar_init_special {"total":120,"task_name":"返回监牢","color":"yellow"}

##任务信息
execute as @a[scores={ready=1,dead=0,punishPos=0}] run function tasks:task_frame/task_msg {\
task_type:"特殊任务",\
task_name:"返回监牢",\
name_color:"#fffc3d",\
task_bg:"已经快到晚上了...尽快回到牢房吧",\
task_desc:"返回对应的牢房中",\
task_award:"无",\
task_fail:"你将被关入惩戒室之中，以儆效尤",\
}
tellraw @a[scores={ready=1,dead=0,num=1..2}] [{"text":"你的牢房为","color":"yellow"},{"text":"1","color":"red"},{"text":"号","color":"yellow"}]
tellraw @a[scores={ready=1,dead=0,num=3..4}] [{"text":"你的牢房为","color":"yellow"},{"text":"2","color":"red"},{"text":"号","color":"yellow"}]
tellraw @a[scores={ready=1,dead=0,num=5..6}] [{"text":"你的牢房为","color":"yellow"},{"text":"3","color":"red"},{"text":"号","color":"yellow"}]
tellraw @a[scores={ready=1,dead=0,num=7..8}] [{"text":"你的牢房为","color":"yellow"},{"text":"4","color":"red"},{"text":"号","color":"yellow"}]
tellraw @a[scores={ready=1,dead=0,num=9..10}] [{"text":"你的牢房为","color":"yellow"},{"text":"5","color":"red"},{"text":"号","color":"yellow"}]
tellraw @a[scores={ready=1,dead=0,num=11..12}] [{"text":"你的牢房为","color":"yellow"},{"text":"6","color":"red"},{"text":"号","color":"yellow"}]
tellraw @a[scores={ready=1,dead=0,num=13..14}] [{"text":"你的牢房为","color":"yellow"},{"text":"7","color":"red"},{"text":"号","color":"yellow"}]
tellraw @a[scores={ready=1,dead=0,num=15..16}] [{"text":"你的牢房为","color":"yellow"},{"text":"8","color":"red"},{"text":"号","color":"yellow"}]
tellraw @a[scores={ready=1,dead=0,num=17..18}] [{"text":"你的牢房为","color":"yellow"},{"text":"9","color":"red"},{"text":"号","color":"yellow"}]
tellraw @a[scores={ready=1,dead=0,num=19..20}] [{"text":"你的牢房为","color":"yellow"},{"text":"10","color":"red"},{"text":"号","color":"yellow"}]

##任务进度设置
scoreboard players set manosaba:data taskT 120
scoreboard players set manosaba:data stage_taskT 120
function tasks:task_frame/bossbar/bossbar_set {"total":120}
