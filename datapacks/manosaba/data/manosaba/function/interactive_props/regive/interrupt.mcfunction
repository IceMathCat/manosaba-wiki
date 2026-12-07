
#item clear
clear @s coal\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"打断",color:red,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
        lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用以打断当前发言环节，进入属于你的打断发言环节","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"落锤于未竟之言...","italic":false,"color":"gray"}],\
        ],\
    item_model="manosaba:interrupt",\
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
            {text:"打断",color:red,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
        lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用以打断当前发言环节，进入属于你的打断发言环节","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"落锤于未竟之言...","italic":false,"color":"gray"}],\
        ],\
    item_model="manosaba:interrupt",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]