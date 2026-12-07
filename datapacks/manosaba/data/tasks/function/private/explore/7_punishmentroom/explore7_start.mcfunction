#在中庭踩点，6个左右

##bossbar
#传参
$function tasks:bossbar/bossbar_init_$(num) {"task_name":"阴森之地","color":"#ffc977"}

##任务信息
execute as @s run function tasks:task_frame/task_msg {\
task_type:"探索任务",\
task_name:"阴森之地",\
name_color:"#fffc3d",\
task_bg:"克服恐惧的最好办法，就是面对它",\
task_desc:"前往惩戒室并停留20秒",\
task_award:"压力值降低",\
task_fail:"每一点偏差，都有可能导向失败的结局",\
}

##任务配置
scoreboard players set @s exploreAdvance 0

##完成检测调用
function tasks:private/explore/7_punishmentroom/explore7_detect
