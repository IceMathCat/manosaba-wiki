execute at @s run playsound manosaba:notice ambient @s ~ ~ ~

tellraw @s [{text:"*  "},\
            {text:"庭审有多个发言环节，若暂时没有 ",color:yellow,italic:true},\
            {text:"嫌疑对象",color:red,italic:true},\
            {text:" 可以先弃票",color:yellow,italic:true},\
            {text:"\n*  "},\
            {text:"庭审环节累积得票",color:yellow,italic:true},\
            {text:"两次",color:gold,italic:true,bold:true},\
            {text:"才会进行",color:yellow,italic:true,bold:false},\
            {text:"处刑",color:red,italic:true,bold:false},\
            {text:"\n(超时投票为一次定处刑对象)",color:gray,italic:true,bold:false},\
            ]

scoreboard players set @s isTipTribunal 1
