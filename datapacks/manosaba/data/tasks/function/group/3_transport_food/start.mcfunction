#在限定时间内收集一定数量散落在地图中的药品到特定位置(暂定医务室)
##任务信息录入
scoreboard players set @a taskNum 1

##bossbar
#传参
function tasks:bossbar/bossbar_init_group {"task_name":"饮水思源","color":"blue"}

##任务信息
execute as @a[scores={ready=1,dead=0,punishPos=0}] run function tasks:task_frame/task_msg {\
    task_type:"集体任务",\
    task_name:"饮水思源",\
    name_color:"#fffc3d",\
    task_bg:"饮用水告罄，去收集一些吧",\
    task_desc:"从客房(或为中庭)收集水资源并提交至后厨",\
    task_award:"越狱进度大幅上升",\
    task_fail:"每一点偏差，都有可能导向失败的结局"\
}

##任务点配置
#/summon minecraft:armor_stand ~ ~ ~ {Marker:true,Tags:[group3],Invisible:true,attributes:[{id:scale,base:0.1}]}
scoreboard players set @e[type=armor_stand,tag=group3] surveyenable 0
scoreboard players set @e[type=armor_stand,limit=1,tag=group3,sort=random] surveyenable 1
tag @n[type=armor_stand,tag=group3,scores={surveyenable=1}] add groupP
scoreboard players set #task:group groupprogress 0

##玩家配置
scoreboard players set @a groupsurvey 0 

##调用完成检测进程
function tasks:group/3_transport_food/detect