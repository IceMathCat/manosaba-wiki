#clear item
clear @s iron_ingot\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"投票跳过",color:green,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用以投票跳过当前阶段，⅔玩家投票跳过则触发跳过；审判庭使用则会跳过到投票环节，若为自由辩论阶段将跳过至最终投票","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"多数人的不耐烦，往往是某个人最后的催命符。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"民主有时候只是一种最高效的谋杀。","italic":false,"color":"gray"}],\
        ],\
    item_model="minecraft:bell",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={noDrop:1b},enchantment_glint_override=false,use_cooldown={cooldown_group:"manosaba:skip",seconds:5}]
#replace item
item replace entity @s hotbar.5 with iron_ingot\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"投票跳过",color:green,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用以投票跳过当前阶段，⅔玩家投票跳过则触发跳过；审判庭使用则会跳过到投票环节，若为自由辩论阶段将跳过至最终投票","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"多数人的不耐烦，往往是某个人最后的催命符。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"民主有时候只是一种最高效的谋杀。","italic":false,"color":"gray"}],\
        ],\
    item_model="minecraft:bell",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={noDrop:1b},enchantment_glint_override=false,use_cooldown={cooldown_group:"manosaba:skip",seconds:5}]