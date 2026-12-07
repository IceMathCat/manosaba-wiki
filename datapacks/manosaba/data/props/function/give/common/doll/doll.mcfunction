give @s minecraft:bell[\
    item_model="manosaba:doll",\
    custom_name={\
        text:"巫毒娃娃",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"绑定一名玩家；绑定完成后若在持有本道具时死亡，绑定目标也会死亡。","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"造型奇怪的娃娃，散发着邪恶的气息...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"哎呀……","color":"light_purple"}]\    
        ],\
    max_stack_size=1,\
    consumable={\
        animation:"none",\
        consume_seconds:9999,\
        has_consume_particles:false\
    },\
    custom_data={doll:0},\
]
