item replace entity @a[tag=eleRegiveWarm] weapon.mainhand with minecraft:heavy_core[\
    custom_name=[{\
        text:"已被拔出引线的魔力电浆炸药",\
        color:"gold",\
        bold:true,italic:false\
    },{\
        text:" [再次使用丢出]",\
        color:"gray",\
        bold:false,italic:true\
    }],\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"右键拔出引线（引线共持续5秒）；再次右键将其丢出，造成大量雷电和爆炸伤害","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[触电]：暂时失能,并进入一段时间的严重虚弱状态","italic":false,"color":"dark_gray"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[震荡]：暂时失能","italic":false,"color":"dark_gray"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"残损的标签上隐约能看到几个字，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"也许这是前辈们尝试逃生所做的道具...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"不是，你都把引线拔了，不丢出去还看我这个b物品描述？","color":"light_purple"}]\
        ],\
    consumable={consume_seconds:0,has_consume_particles:false,sound:intentionally_empty,animation:bow},\
    item_model="minecraft:heavy_core",\
    !max_stack_size,\
    custom_data={electric_grenade:1b},\
    use_cooldown={cooldown_group:"manosaba:electric_grenade",seconds:0.5},\
] 1

tag @a remove eleRegiveWarm

