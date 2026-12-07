#清除打断道具
clear @a coal\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"打断",color:red,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"手持右键以打断当前发言环节！",color:white,bold:false,italic:true},\
            {text:"进入属于你的打断发言环节",color:gray,bold:false,italic:true}\
        ],\
    item_model="manosaba:interrupt",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]

#发起者相关
tag @a remove interrupting
tag @s add interrupting

#初始化
scoreboard players set manosaba:data derivateT 65

#bossbar
bossbar remove derivate
bossbar add derivate [{text:"打断",color:"#F31000",bold:true},{text:" · ",color:gray,bold:true},{text:"驳论  ",color:"#F99D42",bold:true},{text:"发起者",color:gold,bold:true},{text:":  ",color:white,bold:true},{selector:"@a[tag=interrupting,scores={ready=1,dead=0}]",color:yellow,bold:false}]
bossbar set derivate players @a
bossbar set derivate color white
bossbar set derivate visible true
bossbar set minecraft:derivate max 60
bossbar set minecraft:derivate style notched_20

#highlight
effect give @a[tag=interrupting,scores={ready=1,dead=0}] glowing 5 255 true

#title
title @a times 5 70 20
title @a subtitle [{text:"想要进行",color:yellow,bold:true,italic:false},{text:"「 ",color:gold,bold:true,italic:true},{text:"驳论陈述",color:"#F99D42",bold:true,italic:true},{text:" 」",color:gold,bold:true,italic:true}]
title @a title [{text:">>",color:gold,bold:true,italic:false},{selector:"@a[tag=interrupting,scores={ready=1,dead=0}]",color:red,bold:true,italic:false},{text:"<<",color:gold,bold:true,italic:false}]

#sound
execute as @a[scores={volume=3}] at @s run playsound manosaba:savedata_2x ambient @s ~ ~ ~ 0.5
execute as @a[scores={volume=2}] at @s run playsound manosaba:savedata_2x ambient @s ~ ~ ~ 0.4
execute as @a[scores={volume=1}] at @s run playsound manosaba:savedata_2x ambient @s ~ ~ ~ 0.3

#开启自调用进程
function manosaba:framework/tribunal/debate/acts/interrupt/derivate/derivate_progress
