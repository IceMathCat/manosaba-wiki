#发言道具清理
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


#小鸟讲话
tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 啊，下一位是...",color:yellow,bold:false}]
execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

#随机装置
function manosaba:framework/tribunal/execution/equipments/equipment_random

#tag +
tag @a remove isExecuting
tag @r[scores={ready=1,dead=0},tag=executed] add isExecuting

#环节时间
scoreboard players set manosaba:data executeT 51