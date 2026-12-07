give @s minecraft:yellow_glazed_terracotta[\
    custom_name={\
        text:"火柴盒",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得空火柴盒和16根火柴","italic":false,"color":"blue"}],\
        [{"text":"可合成：","bold":true,"italic":false,"color":"yellow"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"简易炸药(1/4) （需要3个本道具以合成）","italic":false,"color":"dark_green"}],\   
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"方便日常使用的火源。点燃火柴的是火柴盒侧边的红磷和火柴头上的氯酸钾哦！","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"请买一根火柴吧...","color":"light_purple"}]\
        ],\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:1,\
    sound:intentionally_empty,\
    animation:bow,\
    },\
    item_model="manosaba:matchbox",\
    max_stack_size=4,\
    custom_data={matchbox:1b},\
] 1

#manosaba:matchbox