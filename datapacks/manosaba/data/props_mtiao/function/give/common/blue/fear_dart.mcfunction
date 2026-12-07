give @s minecraft:echo_shard[\
    item_model="manosaba:fear_dart",\
    custom_name={\
        text:"恐惧袖箭",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"发射一根恐惧箭矢，使被击中的玩家被禁锢3秒","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"被以不合常理的方式强行固定的袖珍手弩，强度堪忧、没有弹药却令人胆颤...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"恐惧不就是最好的装填物不是吗（桀桀桀","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"这事会弄得很可怕,但是方式却非常好,好的可怕","color":"light_purple"}]\    
        ],\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty,\
    },\
    max_stack_size=1,\
    custom_data={fear_shooter:1},\
] 1