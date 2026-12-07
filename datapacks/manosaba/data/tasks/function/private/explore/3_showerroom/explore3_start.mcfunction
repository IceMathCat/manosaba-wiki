

##bossbar
#传参
$function tasks:bossbar/bossbar_init_$(num) {"task_name":"沐雨流光","color":"#ffc977"}

##任务信息
execute as @s run function tasks:task_frame/task_msg {\
task_type:"探索任务",\
task_name:"沐雨流光",\
name_color:"#fffc3d",\
task_bg:"是时候洗个澡了",\
task_desc:"前往浴室并在淋浴喷头下停留10秒",\
task_award:"压力值降低",\
task_fail:"每一点偏差，都有可能导向失败的结局",\
}

##任务配置
scoreboard players set @s exploreAdvance 0

##完成检测调用
function tasks:private/explore/3_showerroom/explore3_detect
