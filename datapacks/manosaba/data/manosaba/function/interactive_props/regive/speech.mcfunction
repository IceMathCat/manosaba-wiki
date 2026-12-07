
#clear item
clear @s coal\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"发言",color:yellow,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
        lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用以进入属于你的发言环节","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"起调于死寂之渊...","italic":false,"color":"gray"}],\
        ],\
    item_model="manosaba:speech",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]
#replace item
item replace entity @s hotbar.4 with coal\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"发言",color:yellow,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
        lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用以进入属于你的发言环节","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"起调于死寂之渊...","italic":false,"color":"gray"}],\
        ],\
    item_model="manosaba:speech",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]