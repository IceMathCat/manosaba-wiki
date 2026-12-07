give @s minecraft:black_shulker_box[\
    item_model="manosaba:tourniquet",\
    custom_name={\
        text:"加压止血带",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"立刻止血，获得30秒抗性提升II","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一卷粗制的加压止血带。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"在危急时刻，这是唯一能拯救你的东西","color":"light_purple"}]\
        ],\
    max_stack_size=2,\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:1,\
        on_consume_effects:[\
            {\
                type:apply_effects,\
                effects:[{\
                    id:resistance,\
                    show_particles:false,\
                    show_icon:true,\
                    duration:600,\
                    amplifier:1,\
                }]\
            }\
        ],\
        sound:{sound_id:"minecraft:item.armor.equip_leather"}\
    },\
    custom_data={medicine:3}\
] 1