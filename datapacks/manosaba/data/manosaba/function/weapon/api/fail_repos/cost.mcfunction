##接收参数 $(cost) -获得武器所需点数
#tellraw
tellraw @s [{text:"*  "},{text:"看起来现在还不是拿取的时机...再做几个任务吧...  ",color:red,italic:true},{text:"『拾取机制』",color:gold,bold:true,underlined:true,hover_event:{action:"show_text",value:[{text:"*  "},\
            {text:"武器的稀有度",color:yellow,italic:true},\
            {text:"会以颜色粒子标识",color:green,italic:true,bold:true},\
            {text:"，需要做一定数量的任务才能拾起",color:yellow,italic:true,bold:false},\
            {text:"场景中的武器",color:red,italic:true,bold:false},\
            {text:"\n*  "},\
            {text:"不同稀有度所需的",color:yellow,italic:true},\
            {text:"任务完成数",color:gold,italic:false,bold:true},\
            {text:"从1开始每级",color:yellow,italic:true,bold:false},\
            {text:" +1",color:red,italic:true,bold:false},\
            {text:"\n(白、绿、蓝、紫、橙、红)",color:gray,italic:true,bold:false},\
            {text:"\n*  "},\
            {text:"场景中的",color:yellow,italic:true},\
            {text:"武器",color:red,italic:true},\
            {text:"正常的预备魔女",color:green,italic:true},\
            {text:"无法交互",color:yellow,italic:true},\
            ]}}]
$tellraw @s [{text:"*  "},{text:"需要完成任务 ",color:gold,italic:true},{text:"( ",color:gray,italic:true},{score:{name:"@s",objective:"weaponCost"},color:red,italic:true},{text:" / ",color:white,italic:true},{text:"$(cost)",color:yellow,italic:true},{text:" )",color:gray,italic:true}]
#sound
playsound manosaba:illegal