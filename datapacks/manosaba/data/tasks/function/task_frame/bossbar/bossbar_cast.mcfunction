#time-cast
function tasks:bossbar/task_time_cast
#color-cast
#tellraw @a {score:{name:"manosaba:data",objective:stage_taskT}}
execute if score manosaba:data judging matches 1 run return 1
$execute if score manosaba:data stage_taskT matches $(stage1_end)..$(total) run return run function tasks:bossbar/bossbar_color_green
$execute if score manosaba:data stage_taskT matches $(stage2_end)..$(stage2_start) run return run function tasks:bossbar/bossbar_color_yellow
$execute if score manosaba:data stage_taskT matches 1..$(stage3_start) run return run function tasks:bossbar/bossbar_color_red


