
#advancement reset
advancement revoke @s only manosaba:interrupt

#return
execute unless score manosaba:data canSpeech matches 1 run return fail

#trigger enable
scoreboard players enable @s interrupted
#msg
tellraw @s [\
    {text:"*  ",color:white,bold:false,italic:false},\
    {text:"你想要进行...\n",color:red,bold:false,italic:true},\
    {text:"¤  ",color:gold,bold:true,italic:true},\
    {text:"反驳、辩解、驳回推论  ",color:yellow,bold:false,italic:true},\
    {text:"[反驳]\n",color:"#FF4141",bold:true,italic:false,underlined:true,click_event:{action:"run_command",command:"/trigger interrupted set -1"}},\
    {text:"¤  ",color:gold,bold:true,italic:true},\
    {text:"反驳、推理、陈述驳论  ",color:yellow,bold:false,italic:true},\
    {text:"[驳论]\n",color:"#FFB341",bold:true,italic:false,underlined:true,click_event:{action:"run_command",command:"/trigger interrupted set -2"}},\
]
#sound
execute as @s at @s run playsound entity.item.pickup ambient @s ~ ~ ~ 0.3 0.5
