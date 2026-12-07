#清除发言道具
clear @a coal\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"发言",color:yellow,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"手持右键以进入属于你的发言环节！",color:white,bold:false,italic:true},\
        ],\
    item_model="manosaba:speech",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]

#发起者相关
tag @a remove speeching
tag @s add speeching

#初始化
scoreboard players set manosaba:data judge2T 95

#bossbar
bossbar remove judge2
bossbar add judge2 [{text:"发言",color:"#1EF7AE",bold:true},{text:" · ",color:gray,bold:true},{text:"审问  ",color:"#CA2F2F",bold:true},{text:"发起者",color:gold,bold:true},{text:":  ",color:white,bold:true},{selector:"@a[tag=speeching,scores={ready=1,dead=0}]",color:yellow,bold:false}]
bossbar set judge2 players @a
bossbar set judge2 color white
bossbar set judge2 visible true
bossbar set minecraft:judge2 max 90
bossbar set minecraft:judge2 style notched_20

#highlight
effect give @a[tag=speeching,scores={ready=1,dead=0}] glowing 5 255 true

#title
title @a times 5 70 20
title @a subtitle [{text:"想要进行",color:yellow,bold:true,italic:false},{text:"「 ",color:gold,bold:true,italic:true},{text:"嫌犯审问",color:"#CA2F2F",bold:true,italic:true},{text:" 」",color:gold,bold:true,italic:true}]
title @a title [{text:">>",color:gold,bold:true,italic:false},{selector:"@a[tag=speeching,scores={ready=1,dead=0}]",color:red,bold:true,italic:false},{text:"<<",color:gold,bold:true,italic:false}]

#sound
execute as @a[scores={volume=3}] at @s run playsound manosaba:savedata_2x ambient @s ~ ~ ~ 0.5
execute as @a[scores={volume=2}] at @s run playsound manosaba:savedata_2x ambient @s ~ ~ ~ 0.4
execute as @a[scores={volume=1}] at @s run playsound manosaba:savedata_2x ambient @s ~ ~ ~ 0.3

#开启自调用进程
function manosaba:framework/tribunal/debate/acts/speech/judge/judge_progress
