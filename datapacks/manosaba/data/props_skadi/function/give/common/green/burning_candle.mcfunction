give @s minecraft:blaze_rod[\
    item_model="minecraft:yellow_candle",\
    custom_name={\
        text:"点燃的蜡烛",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"钝拙近战","color":"#40436b"}],\
        ["",{"text":"1.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.0","bold":true,"italic":false,"color":"red"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        [{"text":"造成火焰伤害","bold":true,"italic":false,"color":"gold"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[灼伤]：每次受伤都会额外附加伤害","italic":false,"color":"dark_gray"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"看似是温柔的烛火，实则也有超过800℃的高温","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"烫烫...烫烫烫烫！","color":"light_purple"}]\
        ],\
    max_stack_size=1,\
    max_damage=6,\
    damage=0,\
    weapon={item_damage_per_attack:1},\
    attribute_modifiers=[\
        {\
            amount:0,\
            type:"minecraft:attack_speed",\
            operation:"add_value",\
            slot:"mainhand",\
            id:"props:base_attack_speed"\
        },\
        {\
            amount:-0.99,\
            type:"minecraft:attack_damage",\
            operation:"add_value",\
            slot:"mainhand",\
            id:"props:base_attack_damage"\
        },\
        {\
            amount:-2,\
            type:"minecraft:entity_interaction_range",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_range"\
        },\
    ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    custom_data={\
        additional_damage:3\
    }\
] 1