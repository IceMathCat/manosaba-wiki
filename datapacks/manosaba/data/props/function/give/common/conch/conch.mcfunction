give @s minecraft:sugar[\
    item_model="manosaba:conch",\
    custom_name={\
        text:"海螺",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用后吹响海螺禁锢附近6格内所有玩家4秒","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"来自某人的嘉奖","italic":false,"color":"gray"}],\                    
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"靠近耳边可以听到来自深海的回响","italic":false,"color":"gray"}],\
    ],\
    max_stack_size=1,\
    consumable={\
        animation:"toot_horn",\
        consume_seconds:1.5,\
        has_consume_particles:false,\
        sound:"minecraft:entity.dolphin.swim"\
    },\
]