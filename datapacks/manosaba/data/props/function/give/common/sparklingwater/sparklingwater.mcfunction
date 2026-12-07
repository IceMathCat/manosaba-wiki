give @s minecraft:bell[\
    item_model="manosaba:sparklingwater",\
    custom_name={\
        text:"气泡水",\
        color:"red",\
        bold:true,italic:false\
    },\
     lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得180秒隐身和缓降","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"似乎是普通的饮料...？","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"彩色泡腾片 ww","color":"light_purple"}]\    
        ],\
    max_stack_size=1,\
    consumable={\
        animation:"drink",\
        consume_seconds:2.20,\
        has_consume_particles:false,\
        sound:"minecraft:entity.generic.drink"\
    }\
]