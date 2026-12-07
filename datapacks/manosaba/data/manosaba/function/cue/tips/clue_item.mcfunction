execute at @s run playsound manosaba:notice ambient @s ~ ~ ~

tellraw @s [{text:"*  "},\
            {text:"冒白星粒子的",color:yellow,italic:true},\
            {text:"掉落物",color:gold,italic:true},\
            {text:"能够使用放大镜调查",color:yellow,italic:true},\
            {text:"\n*  "},\
            {text:"得到的",color:yellow,italic:true},\
            {text:"线索道具",color:aqua,italic:true,bold:true},\
            {text:"能够在",color:yellow,italic:true,bold:false},\
            {text:"魔女审判",color:red,italic:true,bold:false},\
            {text:"时出示",color:yellow,italic:true,bold:false},\
            {text:"\n(将得到的线索道具放入背包线索槽中)",color:gray,italic:true,bold:false},\
            ]

scoreboard players set @s isTipClue 1
