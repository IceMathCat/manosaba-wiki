##监听触发组件 --由符合条件的进程持续调用

#temp reset
scoreboard players reset skip:voted_display alive

#get voted count
execute as @a[scores={ready=1,dead=0,skip_vote=1}] run scoreboard players add skip:voted_display alive 1

tellraw @a[scores={ready=1,dead=0,skipvote_list=1}] [\
    {\
        text:"未投票玩家: ",color:gold,italic:false\
    },\
    {\
        selector:"@a[scores={ready=1,dead=0,skip_vote=0}]",color:red,italic:false\
    },\
    {\
        text:"\n投票进度>>[",color:green,italic:false\
    },\
    {\
        score:{name:"skip:voted_display",objective:"alive"},color:yellow,italic:false\
    },\
    {\
        text:"/",color:white,italic:false\
    },\
    {\
        score:{name:"skip:need",objective:"alive"},color:yellow,italic:false\
    },\
    {\
        text:"]",color:green,italic:false\
    }\
]

#player sta. reset
scoreboard players enable @a skipvote_list
scoreboard players set @a[scores={ready=1,dead=0,skipvote_list=1}] skipvote_list 0

