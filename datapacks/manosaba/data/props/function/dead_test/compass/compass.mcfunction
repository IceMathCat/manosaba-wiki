tellraw @a[scores={ready=1,dead=0},distance=..20] [\
    "\n",\
    {text:"你听见了……她最后一声心跳\n",color:dark_red,italic:true,bold:true,hover_event:{action:"show_text",value:\
    {text:"你附近二十格内有魔法少女死亡",color:gray,italic:true}}},\
]
clear @s minecraft:bell[item_model="minecraft:compass",damage=0] 1
give @s minecraft:bell[\
    item_model="minecraft:compass",\
    custom_name={\
        text:"死亡警报指南针",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"被动道具","color":"#00ffbf"}],\
        [{"text":"被动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"持有时死亡时会提示附近20格内的人","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"指南针可以发出播报...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"这很匪夷所思，因为你不仅看不到，你也听不到。","color":"light_purple"}]\       
        ],\
    max_stack_size=1,\
    max_damage=1,\
    damage=1\
]
