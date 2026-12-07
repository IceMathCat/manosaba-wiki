#调查图书馆，从任务点中找到特定的图书

##bossbar
#传参
$function tasks:bossbar/bossbar_init_$(num) {"task_name":"书海循迹","color":"#a341ff"}

##任务信息
execute as @s run function tasks:task_frame/task_msg {\
task_type:"调查任务",\
task_name:"书海循迹",\
name_color:"#fffc3d",\
task_bg:"图书馆中兴许还有有用的资料",\
task_desc:"使用放大镜(右键长按)调查图书馆内的白色调查点",\
task_award:"越狱进度小幅上升获得随机书本",\
task_fail:"每一点偏差，都有可能导向失败的结局",\
}

##配置有效任务点
tag @e[type=armor_stand,limit=1,sort=random,tag=survey1,tag=!surveyP,scores={surveyenable=1}] add surveyP

##完成检测调用
function tasks:private/survey/1_find_book/survey1_detect
