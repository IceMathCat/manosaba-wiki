give @p minecraft:breeze_rod[\
    item_model="manosaba:cue",\
    custom_name={\
        text:"台球杆",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"钝拙近战","color":"#40436b"}],\
        ["",{"text":"4.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"1.6","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"4.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一根木质的台球杆。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"你会用它来打台球的，对吧？","color":"light_purple"}]\
        ],\
    max_stack_size=1,\
    max_damage=7,\
    damage=0,\
    weapon={item_damage_per_attack:1},\
    attribute_modifiers=[\
        {\
            amount:3,\
            type:"minecraft:attack_damage",\
            operation:"add_value",\
            slot:"mainhand",\
            id:"props:base_attack_speed"\
        },\
        {\
            amount:-2.4,\
            type:"minecraft:attack_speed",\
            operation:"add_value",\
            slot:"mainhand",\
            id:"props:base_attack_speed"\
        },\
        {\
            amount:1,\
            type:"minecraft:entity_interaction_range",\
            operation:"add_value",\
            slot:"mainhand",\
            id:"props:base_attack_range"\
        }\
    ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    custom_data={blunt:1b},\
    item_name="weapon",\
] 1