give @s minecraft:candle[\
    custom_name={\
        text:"蜡烛",\
        color:"green",\
        bold:true,italic:false\
    },\
    custom_data={candle:1b},\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"副手拥有空火柴盒时使用以获得点燃的蜡烛","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"使用时小心烫伤别人...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"蜡烛的蜡油可是很烫很烫的哦……♡","color":"light_purple"}]\
        ],\
    consumable={\
        animation:"block",\
        consume_seconds:0.8,\
        has_consume_particles:false,\
        sound:intentionally_empty\
    },\
    max_stack_size=1,\
    max_damage=20,\
    damage=0\
]