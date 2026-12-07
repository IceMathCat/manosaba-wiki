## 接受参数
## $(task_type)--任务类型
## $(task_name)--任务名 $(name_color)--任务名展示颜色
## $(task_bg)--任务背景<文学性>$(task_desc)--目标简述 $(task_award)--奖励池简述
## $(task_fail)--未完成惩罚

#其中奖励池简述与未完成惩罚只要笼统一些的描述就可以了，比如说->奖励:生活用品；未完成:你将感到紧张焦虑

execute store result storage task:data num short 1 run scoreboard players get @s num
$data modify storage task:data message set value [{text:"$(task_type)",color:gold,bold:false},{text:"-",color:white},{text:"$(task_name)",color:"$(name_color)",bold:true,underlined:true,hover_event:{action:"show_text",value:[\
    {text:"[",color:gold,bold:false,italic:false},\
    {text:"任务目标",color:yellow,bold:false,italic:false},\
    {text:"]  ",color:gold,bold:false,italic:false},\
    {text:"$(task_desc)",color:"#50E22F",bold:false,italic:true},\
]}}]
execute as @s run function tasks:task_frame/task_flow/record with storage task:data

$tellraw @s [\
    {text:"\n ",color:gold,bold:true},\
    {text:"--->>>",color:gold,bold:true},\
    {text:" 任务详情 ",color:yellow,bold:true},\
    {text:"<<<---\n",color:gold,bold:true},\
    \
    {text:"$(task_type):",color:gold,bold:false},\
    {text:"$(task_name)\n",color:"$(name_color)",bold:true},\
    \
    {text:"$(task_bg)\n",color:"#D478FF",bold:false,italic:true},\
    \
    {text:"[",color:gold,bold:false,italic:false},\
    {text:"任务目标",color:yellow,bold:false,italic:false},\
    {text:"]  ",color:gold,bold:false,italic:false},\
    {text:"$(task_desc)\n",color:"#50E22F",bold:false,italic:true},\
    \
    {text:"完成奖励",color:"#00FFA2",bold:false,italic:true},\
    {text:":  ",color:yellow,bold:false,italic:true},\
    {text:"$(task_award)\n",color:"#FFADDE",bold:false,italic:true},\
    \
    {text:"如果没能完成...\n",color:"gray",bold:false,italic:true},\
    {text:"$(task_fail)\n",color:"#AC0000",bold:false,italic:true},\
]

tellraw @s [{"text":"--->",color:gold,bold:true},\
            {"text":">",color:yellow,bold:true},\
            {"text":"> ",color:gold,bold:true},\
            {"text":"💡",color:yellow,bold:false},\
            {"text":" TIPS ",color:white,bold:true},\
            {"text":"💡",color:yellow,bold:false},\
            {"text":" <",color:gold,bold:true},\
            {"text":"<",color:yellow,bold:true},\
            {"text":"<---",color:gold,bold:true},\
            ]
execute store result score @s general_random run random value 1..2
execute if score @s general_random matches 1 as @s run return run function tasks:task_frame/tips/general_tips
execute unless score @s role matches 2.. as @s run return run function tasks:task_frame/tips/reserve_majo_tips
execute if score @s role matches 2 as @s run return run function tasks:task_frame/tips/accomplice_tips
execute if score @s role matches 3 as @s run return run function tasks:task_frame/tips/majo_tips
execute if score @s role matches 4 as @s run return run function tasks:task_frame/tips/killer_majo_tips
tellraw @s {text:" ",color:gold,bold:true}




##调用范例
#function tasks:task_msg {\
#task_type:"",\
#task_name:"",\
#name_color:"",\
#task_bg:"",\
#task_desc:"",\
#task_award:"",\
#task_fail:"",\}
