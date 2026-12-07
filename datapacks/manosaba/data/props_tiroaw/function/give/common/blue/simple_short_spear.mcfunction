give @p minecraft:breeze_rod[\
    item_model="manosaba:simple_short_spear",\
    custom_name={\
        text:"简易短矛",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"锐利近战","color":"#ff301a"}],\
        ["",{"text":"4.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"4.0","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"2.0","bold":true,"italic":false,"color":"red"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        [{"text":"从背后发动攻击时造成16点伤害","bold":true,"italic":false,"color":"gold"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一节断裂的栅栏，尖端尚且锋利。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"它也许只能伤害信任你的人...","color":"light_purple"}]\
        ],\
    max_stack_size=1,\
    max_damage=7,\
    damage=0,\
    weapon={item_damage_per_attack:1},\
    attribute_modifiers=[\
        {\
            amount:3,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_damage"\
        },\
        {\
            amount:-1,\
            type:"minecraft:entity_interaction_range",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_range"\
        },\
    ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    custom_data={sharp:1b}\
] 1