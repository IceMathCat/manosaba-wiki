give @s minecraft:breeze_rod[\
    item_model="manosaba:dagger",\
    custom_name={\
        text:"匕首",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"锐利近战","color":"#ff301a"}],\
        ["",{"text":"4.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"5.0","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"2.5","bold":true,"italic":false,"color":"red"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        ["",{"text":"+20% ","bold":true,"italic":false,"color":"green"},{"atlas":"minecraft:gui","sprite":"mob_effect/speed","italic":false,"color":"white"},{"text":"  （在副手时）","color":"gold","bold":true,"italic":false}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一把普通的匕首? 做工较为精细。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"像是影视剧中会出现的道具","color":"light_purple"}]\
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    max_stack_size=1,\
    max_damage=12,\
    damage=0,\
    attribute_modifiers=[\
        {\
            amount:3,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_damage"\
        },\
        {\
            amount:-0.5,\
            type:"minecraft:entity_interaction_range",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_range"\
        },\
        {\
            amount:1,\
            type:"minecraft:attack_speed",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        },\
        {\
            amount:0.02,\
            type:"movement_speed",\
            slot:"offhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        }\
    ],\
    weapon={item_damage_per_attack:1},\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:{\
            sound_id:"",\
            range:0,\
        }\
    },\
    custom_data={\
        sharp:1b\
    }\
] 1