#修复垃圾滑槽盖板

##bossbar
#传参
$function tasks:bossbar/bossbar_init_$(num) {"task_name":"安全保障","color":"#a341ff"}

##任务信息
execute as @s run function tasks:task_frame/task_msg {\
task_type:"调查任务",\
task_name:"安全保障",\
name_color:"#fffc3d",\
task_bg:"如果有人从滑槽掉下去...后果不堪设想",\
task_desc:"使用放大镜(右键长按)调查浴室垃圾滑槽周边的白色调查点",\
task_award:"越狱进度小幅上升",\
task_fail:"每一点偏差，都有可能导向失败的结局",\
}

##配置有效任务点
#summon minecraft:armor_stand ~ ~ ~ {Marker:true,Tags:[survey3],Invisible:true,attributes:[{id:scale,base:0.1}]}
tag @e[type=armor_stand,limit=1,sort=random,tag=survey3,tag=!surveyP,scores={surveyenable=1}] add surveyP

##调用完成检测进程
function tasks:private/survey/3_fix_cover/survey3_detect