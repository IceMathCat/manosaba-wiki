#调查监牢

##bossbar
#传参
$function tasks:bossbar/bossbar_init_$(num) {"task_name":"药物收集","color":"#a341ff"}

##任务信息
execute as @s run function tasks:task_frame/task_msg {\
task_type:"调查任务",\
task_name:"药物收集",\
name_color:"#fffc3d",\
task_bg:"清点一下医务室的药物吧",\
task_desc:"使用放大镜(右键长按)调查医务室内的白色调查点",\
task_award:"越狱进度小幅上升，获得随机药物",\
task_fail:"每一点偏差，都有可能导向失败的结局",\
}

##配置有效任务点
#summon minecraft:armor_stand ~ ~ ~ {Marker:true,Tags:[survey2],Invisible:true,attributes:[{id:scale,base:0.1}]}
tag @e[type=armor_stand,limit=1,sort=random,tag=survey2,tag=!surveyP,scores={surveyenable=1}] add surveyP

##调用完成检测进程
function tasks:private/survey/2_prison/survey2_detect