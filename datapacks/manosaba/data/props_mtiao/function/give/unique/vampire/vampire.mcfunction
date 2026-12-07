give @s feather[\
    custom_name={\
        text:"吸血鬼之牙",\
        color:"red",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"独特主动钝拙近战","color":"#40436b"}],\
        ["",{"text":"2.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"该道具获取渠道已被优化，无法正常获取使用","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"“呵，罪恶的魔女居然也想沾染血族的诅咒”","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"“那么，无知的魔女，孤将机会赐予你：要求很简单，撑过考验，获得资格”","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"随意接受诡异的仪式真的没问题吗...","italic":false,"color":"gray"}],\    
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"那接下来请作为吸血鬼在魔女岛生存下去吧！","color":"light_purple"}]\      
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    item_model="manosaba:vampire_tooth",\
    !max_stack_size,\
    max_damage=100,\
    damage=99,\
    custom_data={"vampire":1},\
    attribute_modifiers=[\
        {\
            amount:1,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        },\
        {\
            amount:-1,\
            type:"entity_interaction_range",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        },\
    ],\
        consumable={\
        has_consume_particles:false,\
        consume_seconds:1000000000,\
        sound:intentionally_empty,\
        animation:block\
    },\
        use_cooldown={seconds:120},\
] 1