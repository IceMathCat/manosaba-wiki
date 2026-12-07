tellraw @s [{"text":"鲜血连成珠链，从伤口连至刀身...","color":"red"}]
damage @s 4 minecraft:player_attack
item replace entity @s weapon.mainhand with minecraft:beacon[\
    item_model="manosaba:katana",\
    custom_name={\
        text:"妖刀",\
        color:"red",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"警告：使用该道具的最坏后果是死亡。除非你知道自己在干什么，请不要使用。","color":"red"}],\
        [{"text":"被动钝拙近战","color":"#ff301a"}],\
        ["",{"text":"7.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.6","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        [{"text":"被动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"手持时若4格范围有玩家则对其造成30点窒息伤害，然后你失去7点最大生命值，冷却0.5秒","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"你用鲜血写就承诺，以杀戮平息它的怒火。","italic":false,"color":"gray"}],\                    
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"而代价，则是你的一切...","italic":false,"color":"gray"}],\
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    max_stack_size=1,\
    enchantments={binding_curse:1},\
    attribute_modifiers=[\
        {\
            type:"minecraft:attack_damage",\
            operation:"add_value",\
            amount:6,\
            slot:"mainhand",\
            id:"minecraft:base_attack_damage"\
        },\
        {\
            type:"minecraft:attack_speed",\
            operation:"add_value",\
            amount:-2.4,\
            slot:"mainhand",\
            id:"minecraft:base_attack_speed"\
        }\
    ]\
]