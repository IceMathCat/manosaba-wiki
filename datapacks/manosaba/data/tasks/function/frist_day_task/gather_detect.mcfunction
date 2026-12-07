function tasks:frist_day_task/blockade
execute as @a[scores={dead=0,ready=1},gamemode=adventure] unless entity @s[x=430,y=5,z=477,dx=21,dy=5,dz=46] run tag @s add be_late
execute as @a[tag=be_late] run function props_tiroaw:api/health_operation/data_get {"data":-4}
scoreboard players set #task:warden taskWardenTimer 0
execute if entity @a[tag=be_late] run function tasks:frist_day_task/warden_says/part2-1
execute unless entity @a[tag=be_late] run function tasks:frist_day_task/warden_says/part2-2

##bossbar更新
scoreboard players set manosaba:data stage_taskT 55
function tasks:task_frame/bossbar/bossbar_set {"total":55}
function tasks:bossbar/bossbar_init_special {"task_name":"典狱长的讲话","color":"#a341ff","total":55}

