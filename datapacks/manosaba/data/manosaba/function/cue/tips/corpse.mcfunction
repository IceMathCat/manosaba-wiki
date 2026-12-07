execute at @s run playsound manosaba:notice ambient @s ~ ~ ~

tellraw @s [{text:"*  ",color:white,italic:false},\
            {text:"靠近尸体打开背包点击",color:yellow,italic:true},\
            {text:" 搜索遗体 ",color:dark_purple,italic:true},\
            {text:"能够搜索遗体物品",color:yellow,italic:true},\
            {text:"\n*  ",color:white,italic:false},\
            {text:"使用",color:yellow,italic:true},\
            {text:"放大镜",color:aqua,italic:true,bold:true},\
            {text:"能够查看尸检信息，选择是否上报",color:yellow,italic:true,bold:false},\
            {text:"\n*  ",color:white,italic:false},\
            {text:"蹲下空手右键尸体 ",color:red,italic:true,bold:false},\
            {text:"能够搬起尸体",color:yellow,italic:true,bold:false},\
            ]

scoreboard players set @s isTipCorpse 1
