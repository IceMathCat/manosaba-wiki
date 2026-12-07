#限定时间内完成宅邸内所有需要清洁的点位，点位将高亮标识，所有人可见
##任务信息录入
scoreboard players set @a taskNum 2

##bossbar
#传参
function tasks:bossbar/bossbar_init_group {"task_name":"大清洗","color":"#fffc3d"}

##任务信息
execute as @a[scores={ready=1,dead=0,punishPos=0}] run function tasks:task_frame/task_msg {\
    task_type:"集体任务",\
    task_name:"大清洗",\
    name_color:"#fffc3d",\
    task_bg:"“一个良好的环境是越狱成功的前提”",\
    task_desc:"清扫室内各处污迹",\
    task_award:"越狱进度大幅上升",\
    task_fail:"你将不得不生活在一个脏乱差的环境中"\
}


##任务点配置
#/summon minecraft:armor_stand ~ ~ ~ {Marker:true,Tags:[group2],Invisible:true,attributes:[{id:scale,base:0.1}]}
tag @e[type=armor_stand,sort=random,tag=group2,scores={surveyenable=1}] add groupP
scoreboard players set #task:group groupprogress 0

##调用完成检测进程
function tasks:group/2_sweep_floor/group2_detect