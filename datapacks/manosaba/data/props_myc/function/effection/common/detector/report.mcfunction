##接收参数 $(name)

#report
$tellraw @p[tag=detector_used,scores={ready=1,dead=0},distance=..3] [{text:"*  "},\
            {text:"玩家 ",color:yellow,italic:true},\
            {text:"$(name)",color:red,italic:true},\
            {text:" 的身上有 ",color:yellow,italic:true},\
            {text:" 槽位正在被占用...",color:yellow,italic:true},\
            ]

#sound
execute as @p[tag=detector_used,scores={ready=1,dead=0},distance=..3] at @s run playsound manosaba:notice ambient @s ~ ~ ~ 0.5