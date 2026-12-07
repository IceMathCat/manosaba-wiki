##任务信息
scoreboard players set manosaba:data stage_taskT 60
function tasks:task_frame/bossbar/bossbar_set {"total":60}
function tasks:bossbar/bossbar_init_special {"task_name":"初次集会","color":"#a341ff","total":60}
execute as @a run function tasks:task_frame/task_msg {\
task_type:"特殊任务",\
task_name:"集合",\
name_color:"#fffc3d",\
task_bg:"自称典狱长的猫头鹰似乎有事要说",\
task_desc:"前往一层会客厅",\
task_award:"无",\
task_fail:"你逃不掉的",\
}
schedule function tasks:frist_day_task/gather_detect 60s

#天赋激活
schedule function talent:talent_give/give 1t