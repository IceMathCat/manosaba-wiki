execute at @s run playsound manosaba:notice ambient @s ~ ~ ~

tellraw @s [{text:"*  "},\
            {text:"放大镜使用时",color:green,italic:true},\
            {text:"不要离可调查点太近",color:yellow,italic:true},\
            {text:"\n*  "},\
            {text:"将放大镜对准",color:green,italic:true},\
            {text:"掉落物",color:yellow,italic:true},\
            {text:"使用，或许会有意想不到的效果...",color:green,italic:true},\
            ]

scoreboard players set @s isTipMagnify 1
