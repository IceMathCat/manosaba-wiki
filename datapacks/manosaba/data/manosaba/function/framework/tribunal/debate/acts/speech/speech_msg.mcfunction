#advancement reset
advancement revoke @s only manosaba:speech

#return
execute unless score manosaba:data canSpeech matches 1 run return fail

#trigger enable
scoreboard players enable @s speeched
#msg
tellraw @s [\
    {text:"*  ",color:white,bold:false,italic:false},\
    {text:"你想要进行...\n",color:red,bold:false,italic:true},\
    {text:"¤  ",color:gold,bold:true,italic:true},\
    {text:"审问、质问、嫌犯质询  ",color:yellow,bold:false,italic:true},\
    {text:"[审问]\n",color:"#CA2F2F",bold:true,italic:false,underlined:true,click_event:{action:"run_command",command:"/trigger speeched set -1"}},\
    {text:"¤  ",color:gold,bold:true,italic:true},\
    {text:"询问、引证、梳理线索  ",color:yellow,bold:false,italic:true},\
    {text:"[梳理]\n",color:"#C941FF",bold:true,italic:false,underlined:true,click_event:{action:"run_command",command:"/trigger speeched set -2"}},\
    {text:"¤  ",color:gold,bold:true,italic:true},\
    {text:"举证、推理、陈述推论  ",color:yellow,bold:false,italic:true},\
    {text:"[推论]\n",color:"#4197FF",bold:true,italic:false,underlined:true,click_event:{action:"run_command",command:"/trigger speeched set -3"}},\
]
#sound
execute as @s at @s run playsound entity.item.pickup ambient @s ~ ~ ~ 0.3 0.5

