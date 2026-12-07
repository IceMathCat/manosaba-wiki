#clear item
clear @s iron_ingot\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"地图显示器",color:red,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"手持时将在屏幕上显示场景地图，使用以切换地图层级","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"魔女图鉴上的地图，整个监狱的构造都标得一清二楚。","italic":false,"color":"gray"}],\
        ],\
    item_model="minecraft:filled_map",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b,"map":1b}]
#replace item
item replace entity @s hotbar.5 with iron_ingot\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"地图显示器",color:red,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"手持时将在屏幕上显示场景地图，使用以切换地图层级","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"魔女图鉴上的地图，整个监狱的构造都标得一清二楚。","italic":false,"color":"gray"}],\
        ],\
    item_model="minecraft:filled_map",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={noDrop:1b,map:1b}]