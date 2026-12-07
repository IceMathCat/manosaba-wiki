execute at @s run playsound manosaba:notice ambient @s ~ ~ ~

tellraw @s [{text:"*  "},\
            {text:"餐厅取餐处的 ",color:yellow,italic:true},\
            {text:"蘑菇煲 ",color:gold,italic:true},\
            {text:"空手右键",color:red,italic:true},\
            {text:"能够",color:yellow,italic:true},\
            {text:" 获取食物",color:green,italic:true},\
            ]

scoreboard players set @s isTipFood 1
