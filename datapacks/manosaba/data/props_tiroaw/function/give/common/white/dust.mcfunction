give @s minecraft:gray_dye[\
    custom_name={\
        text:"灰尘",\
        color:"white",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"在自己周围创造短暂的烟雾，获得1秒速度II","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"即便化为尘土，亦有其价值...","italic":false,"color":"gray"}],\
        ],\
    max_stack_size=16,\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty,\
    },\
    custom_data={\
        dust:1\
    }\
]