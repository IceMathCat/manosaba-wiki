##任务类型录入
scoreboard players set @a taskType 4
scoreboard players set manosaba:data taskType 4

##bossbar
scoreboard players set manosaba:data taskT 140
function tasks:task_frame/bossbar/bossbar_set {"total":25}
scoreboard players set manosaba:data stage_taskT 25
function tasks:bossbar/bossbar_init_special {"task_name":"典狱长的信息","color":"#a341ff","total":25}


##任务信息
scoreboard players set #task:warden taskWardenTimer 0
function tasks:frist_day_task/warden_says/part1

##路牌显示
function manosaba:cue/tips/firstdaytask
function manosaba:cue/tips/firstdayguide

##环境配置
kill @e[type=item_display,tag=warden]
function tasks:back_prison/door_operation/close_door
fill 452 5 496 452 9 502 minecraft:barrier replace air
fill 450 5 505 430 8 505 minecraft:barrier replace air
fill 439 5 476 442 9 476 air replace barrier
summon minecraft:item_display 440.5 5 515 {\
    item_display: "head", \
    transformation: {\
        left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [3f, 3f, 3f], \
        translation: [0.0f, -0.5f, 0.0f]\
    },\
    item: {\
        components: {\
            "minecraft:item_model": "manosaba:prison_warden", \
        }, \
        count: 1, \
        id: "minecraft:waxed_exposed_copper"\
    },\
    Tags: ["warden"],\
}
execute as @e[type=item_display,tag=warden,limit=1] at @s run tp @s ~0.5 ~0.3 ~ facing 441 6 478


##调用时序
schedule function tasks:frist_day_task/gather 30s

