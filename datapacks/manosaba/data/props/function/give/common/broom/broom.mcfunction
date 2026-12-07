give @s minecraft:bone[\
    item_model="manosaba:broom",\
    max_stack_size=1,\
    custom_name={\
        text:"扫帚",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"30%概率获得8秒速度III","italic":false,"color":"blue"}],\
        [{"text":"可合成：","bold":true,"italic":false,"color":"yellow"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"稻草人(1/2)（需要两个本道具以合成）","italic":false,"color":"dark_green"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"其中蕴含些许魔力，长期使用可能导致损坏并散架。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"说不定……这是一个魔法扫帚","color":"light_purple"}]\
        ],\
    consumable={\
        animation:"brush",\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:"minecraft:item.brush.brushing.generic",\
        on_consume_effects:[\
            {\
                type:"apply_effects",\
                effects:[\
                    {\
                        id:"minecraft:speed",\
                        amplifier:2,\
                        duration:160,\
                        show_particles:false\
                    }\
                ],\
                probability:0.3\
            }\
        ]\
    },\
    weapon={},\
    max_damage=8,\
    damage=0\
]