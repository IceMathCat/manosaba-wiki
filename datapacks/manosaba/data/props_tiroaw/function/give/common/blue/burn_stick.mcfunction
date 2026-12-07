give @s minecraft:blaze_rod[\
    item_model="manosaba:burn_stick",\
    custom_name={\
        text:"烧火棍",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"钝拙近战","color":"#40436b"}],\
        ["",{"text":"2.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"1.6","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        [{"text":"造成火焰伤害","bold":true,"italic":false,"color":"gold"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[灼伤]：每次受伤都会额外附加伤害","italic":false,"color":"dark_gray"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"其一端在炉火中烧至红热，宛若朝阳。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"很遗憾，它并不能用来止血...","color":"light_purple"}]\
        ],\
    max_stack_size=1,\
    max_damage=10,\
    damage=0,\
    weapon={item_damage_per_attack:1},\
    attribute_modifiers=[\
        {\
            amount:1,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_damage"\
        },\
        {\
            amount:-2.4,\
            type:"minecraft:attack_speed",\
            operation:"add_value",\
            slot:"mainhand",\
            id:"props:base_attack_speed"\
        }\
    ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    custom_data={\
        additional_damage:1\
    }\
] 1