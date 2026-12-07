give @s minecraft:dried_kelp[\
    item_model="manosaba:grilled_pear",\
    custom_name={\
        text:"焗雪梨",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"食物","color":"#756239"}],\
        ["",{"text":"10.0","bold":true,"italic":false,"color":"white"},{"text":" 🍖","color":"#c04d00","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"10.0","bold":true,"italic":false,"color":"white"},{"text":" 🍖","italic":false,"color":"#ffd000"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"着火5秒","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一个“熟透了”的雪梨，可以回复大量饱食度","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"那么，代价是什么呢？","color":"light_purple"}]\
        ],\
    consumable={\
        animation:"eat",\
        has_consume_particles:false,\
        consume_seconds:4,\
    },\
    food={\
        nutrition:10,\
        saturation:10,\
    },\
    damage_resistant={types:"#is_fire"},\
    max_stack_size=16,\
    custom_data={\
        potion:9\
    }\
] 1