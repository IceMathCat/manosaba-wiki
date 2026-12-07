execute at @s run playsound manosaba:notice ambient @s ~ ~ ~

tellraw @s [{text:"*  "},\
            {text:"短期内 ",color:yellow,italic:true},\
            {text:"恢复的生命值",color:green,italic:true},\
            {text:" 过多时，将引发",color:yellow,italic:true},\
            {text:"『恢复综合征』",color:gold,italic:true,bold:true,underlined:true,hover_event:{action:"show_text","value":{text:"因身体调用过多资源用于修复损伤引起的暂时性虚损\n短时间内恢复的越多，引发的症状将越严重...\n(该状态会随时间自然解除)",color:"#fcb7d2",italic:true}}},\
            ]

scoreboard players set @s isTipRegen 1
