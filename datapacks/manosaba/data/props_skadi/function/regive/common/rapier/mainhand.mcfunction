item replace entity @a[tag=rapier] weapon.mainhand with minecraft:netherite_sword[\
    item_name=["weapon"],\
    unbreakable={},\
    custom_name={\
        text:"西洋长剑",\
        color:"red",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动锐利近战","color":"#ff301a"}],\
        ["",{"text":"2.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.8","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.1","bold":true,"italic":false,"color":"green"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        [{"text":"10.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用后可以招架1秒，若招架失败则会禁用后撤4秒并获得4秒虚弱II","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"主手手持时在地面上蹲下可以消耗饱食度后撤（冷却1秒）；在后撤后0.5秒~0.6秒期间使用可以猛冲并在0.5秒内攻击力+18","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"若刚好在第0.55秒使用则获得1秒抗性提升III","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"当你碰到它的时候，无数击剑剑术技巧瞬间传入了你的脑海，","italic":false,"color":"gray"}],\
        ["",{"text":"    ","italic":false,"color":"yellow"},{"text":"你也看到了它的主人，那是一名技艺极度精湛的天才，但却尽做些恃强欺弱之事。","italic":false,"color":"gray"}],\
        ["",{"text":"    ","italic":false,"color":"yellow"},{"text":"最终，她被送入这座监牢：剑被他人盗窃用于行凶，反过来杀死了她自己。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"凭猛冲击杀集锦来找Deso1atSkadi领取一份肯德基疯狂星期四","color":"light_purple"}]\
        ],\
    tooltip_display={hidden_components:[attribute_modifiers,unbreakable]},\    
    attribute_modifiers=[\
        {\
            amount:1,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_damage"\
        },\
        {\
            amount:0.1,\
            type:"minecraft:entity_interaction_range",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_range"\
        },\
        {\
            amount:-2.2,\
            type:"minecraft:attack_speed",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        }\
    ],\
    use_cooldown={seconds:10,cooldown_group:"manosaba:rapier"},\
    max_damage=20,\
    item_model="manosaba:rapier",\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:0,\
    sound:intentionally_empty,\
    },\
    max_stack_size=1,\
    custom_data={sharp:1b},\
] 1
tag @a[tag=rapier] remove rapier