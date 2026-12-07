give @s minecraft:potion[\
    item_model="manosaba:luminol",\
    custom_name={\
        text:"鲁米诺试剂",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"丢出一个鲁米诺瓶，使附近沾染过血迹的玩家发出荧光","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"鲁米诺试剂可以显现出极微量的血迹形态。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"不论凶手曾几次试图洗去这份罪责...","color":"light_purple"}]\
        ],\
    tooltip_display={hidden_components:[potion_contents]},\    
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:{sound_id:""}\
    },\
    max_stack_size=2,\
    custom_data={luminol:1}\
]

