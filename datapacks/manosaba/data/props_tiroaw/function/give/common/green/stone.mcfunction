give @p minecraft:stone[\
    item_model="minecraft:stone",\
    custom_name={\
        text:"石料",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动钝拙近战","color":"#40436b"}],\
        ["",{"text":"5.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"1.0","bold":true,"italic":false,"color":"red"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        ["",{"text":"-20% ","bold":true,"italic":false,"color":"red"},{"atlas":"minecraft:gui","sprite":"mob_effect/speed","italic":false,"color":"white"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"对前方1.8格的玩家造成12点钝器伤害，若重击成功该武器损毁","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一块未经处理的石材，很重。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"也许有一天，他会变成一尊精妙绝伦的雕塑","color":"light_purple"}]\
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    max_stack_size=1,\
    attribute_modifiers=[\
        {\
            amount:4,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        },\
        {\
            amount:-3,\
            type:"minecraft:attack_speed",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        },\
        {\
            amount:-0.02,\
            type:"minecraft:movement_speed",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_movement_speed"\
        },\
    ],\
    consumable={\
        animation:"spyglass",\
        has_consume_particles:false,\
        consume_seconds:32767,\
        sound:{sound_id:""},\
    },\
    item_name="weapon",\
    custom_data={blunt:1b},\
] 1