#在中庭踩点，6个左右

##bossbar
#传参
$function tasks:bossbar/bossbar_init_$(num) {"task_name":"临床规培","color":"#ffc977"}

##任务信息
execute as @s run function tasks:task_frame/task_msg {\
task_type:"探索任务",\
task_name:"临床规培(彩蛋)",\
name_color:"#fffc3d",\
task_bg:"前往医务室坐牢(划掉)学习",\
task_desc:"前往医务室并停留40秒",\
task_award:"压力值降低?",\
task_fail:"每一点偏差，都有可能导向失败的结局",\
}

##任务配置
scoreboard players set @s exploreAdvance 0

##完成检测调用
function tasks:private/explore/14_infirmary/explore14_detect
