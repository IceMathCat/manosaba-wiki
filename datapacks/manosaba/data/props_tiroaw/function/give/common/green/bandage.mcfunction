give @s minecraft:white_shulker_box[\
    item_model="manosaba:bandage",\
    custom_name={\
        text:"绷带",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"立刻恢复2点生命值","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一个包装简单的医用绷带。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"就像FPS游戏里的一样","color":"light_purple"}]\
        ],\
    max_stack_size=16,\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:1.5,\
        on_consume_effects:[{\
            type:apply_effects,\
            effects:[{\
                id:regeneration,\
                show_particles:false,\
                show_icon:false,\
                duration:6,\
                amplifier:4,\
            }]\
        }],\
        sound:{sound_id:"minecraft:item.armor.equip_leather"}\
    },\
    custom_data={medicine:1},\
] 1