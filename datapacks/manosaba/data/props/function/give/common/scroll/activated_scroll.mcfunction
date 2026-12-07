give @s minecraft:sugar[\
    item_model="manosaba:activated_scroll",\
    custom_name={\
        text:"展开的绘卷",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"丢到地上可生成画中世界通道，持续把附近的人吸入画中世界","italic":false,"color":"blue"}],\
        ["",{"text":"     ","italic":false,"color":"dark_aqua"},{"text":"90秒后绘卷魔力耗尽，将画中世界的人和尸体送出","italic":false,"color":"blue"}],\
        ["",{"text":"     ","italic":false,"color":"dark_aqua"},{"text":"再次右键使用可以转变回普通绘卷","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"你得到了她的许可,瞥见了画中世界的一隅，","italic":false,"color":"gray"}],\                    
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"但是要小心被困在其中噢……","italic":false,"color":"gray"}],\
    ],\
    max_stack_size=1,\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:"minecraft:item.book.page_turn"\
    }\
]
