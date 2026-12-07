#调查浴室，打扫垃圾

##bossbar
#传参
$function tasks:bossbar/bossbar_init_$(num) {"task_name":"濯尘凝露","color":"#a341ff"}

##任务信息
execute as @s run function tasks:task_frame/task_msg {\
task_type:"调查任务",\
task_name:"濯尘凝露",\
name_color:"#fffc3d",\
task_bg:"整理一下浴室吧",\
task_desc:"使用放大镜(右键长按)调查浴室内的白色调查点",\
task_award:"越狱进度小幅上升，获得随机杂物",\
task_fail:"每一点偏差，都有可能导向失败的结局",\
}

##配置有效任务点
#/summon minecraft:armor_stand ~ ~ ~ {Marker:true,Tags:[survey4],Invisible:true,attributes:[{id:scale,base:0.1}]}
tag @e[type=armor_stand,limit=1,sort=random,tag=survey4,tag=!surveyP,scores={surveyenable=1}] add surveyP

##完成检测调用
function tasks:private/survey/4_clear_showerroom/survey4_detect
