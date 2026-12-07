advancement revoke @s only props_tiroaw:twitch_0
clear @s copper_sword[item_model="manosaba:twitch"]
give @s minecraft:copper_sword[\
    item_model="manosaba:twitch",\
    custom_name={\
        text:"推一推",\
        color:"white",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动钝拙近战？","color":"#40436b"}],\
        ["",{"text":"0.01","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"4.0","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        ["",{"text":"-99% 击退","bold":true,"italic":false,"color":"red"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"切换档位","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"友善交流专用。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"坠木，I want to 和你PVP。","color":"light_purple"}]\
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\    
    max_stack_size=1,\
    attribute_modifiers=[\
        {\
            type:"minecraft:attack_damage",\
            operation:"add_value",\
            amount:-0.99,\
            slot:"mainhand",\
            id:"minecraft:base_attack_damage"\
        },\
        {\
            type:"minecraft:attack_knockback",\
            operation:"add_value",\
            amount:-0.99,\
            slot:"mainhand",\
            id:"minecraft:base_attack_damage"\
        },\
    ],\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:0.2,\
        sound:{\
            sound_id:"minecraft:block.amethyst_block.hit",\
            range:0,\
        }\
    },\
    custom_data={\
        twitch:0\
    }\
]