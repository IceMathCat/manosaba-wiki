give @s minecraft:gray_shulker_box[\
    item_model="manosaba:medical_kit",\
    custom_name={\
        text:"医疗包",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"立刻恢复8点生命值","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"装有伤口处理物品的医疗包。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"希望你不会用上它","color":"light_purple"}]\
        ],\
    max_stack_size=4,\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:3,\
        on_consume_effects:[\
            {\
                type:apply_effects,\
                effects:[{\
                    id:regeneration,\
                    show_particles:false,\
                    show_icon:false,\
                    duration:8,\
                    amplifier:5,\
                }]\
            },\
            {\
                type:remove_effects,\
                effects:[\
                    instant_damage,\
                    poison,\
                    wither\
                ]\
            }\
        ],\
        sound:{sound_id:"minecraft:item.armor.equip_leather"}\
    },\
    custom_data={medicine:2}\
] 1