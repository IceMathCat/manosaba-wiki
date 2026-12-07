$give @s minecraft:bell[\
    item_model="manosaba:sculpture",\
    custom_name={\
        text:"肖像玩偶",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"前4次使用时意志力小幅提升；第5次使用时意志力大幅下降并通报一个最近死亡的随机玩家","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一尊造型别致的石膏像，似乎可以与其沟通...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"好像藏有线索...？","color":"light_purple"}]\    
        ],\
    max_stack_size=1,\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:"minecraft:block.stone.break"\
    },\
    max_damage=4,\
    damage=$(damage)\
]
