give @s minecraft:iron_chain[\
    item_model="manosaba:spear",\
    custom_name={\
        text:"简易长矛",\
        color:"red",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"独特锐利近战","color":"#ff301a"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        ["",{"text":"10000.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.6","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"9.0","bold":true,"italic":false,"color":"green"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"拥有极长的攻击距离，可以从背后扎破彩色气球。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"i诺tv","color":"light_purple"}]\
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\    
    max_stack_size=1,\
    max_damage=1,\
    damage=0,\
    attribute_modifiers=[\
        {\
            amount:6,\
            type:"minecraft:entity_interaction_range",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_range"\
        },\
        {\
            amount:9999,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_damage"\
        }\
    ],custom_data={sharp:1b}\
]