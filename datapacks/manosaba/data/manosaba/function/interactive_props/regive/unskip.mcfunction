#clear item
clear @s iron_ingot\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"取消投票",color:red,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用以取消投票跳过当前阶段","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"...当然，你也有反悔的权利。","italic":false,"color":"gray"}],\
        ],\
    item_model="minecraft:bell",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty,\
        },\
    custom_data={noDrop:1b},\
    enchantment_glint_override=true,use_cooldown={cooldown_group:"manosaba:skip",seconds:5}]
#replace item
item replace entity @s hotbar.5 with iron_ingot\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"取消投票",color:red,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用以取消投票跳过当前阶段","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"...当然，你也有反悔的权利。","italic":false,"color":"gray"}],\
        ],\
    item_model="minecraft:bell",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={noDrop:1b},\
    enchantment_glint_override=true,use_cooldown={cooldown_group:"manosaba:skip",seconds:5}]