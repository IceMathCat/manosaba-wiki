give @s minecraft:blaze_rod[\
    custom_name={\
        text:"真视结晶",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使附近16格范围内的所有玩家发光","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"打碎后能够让周围的一切无所遁形","italic":false,"color":"gray"}],\
        ],\
    consumable={consume_seconds:0,has_consume_particles:true,sound:block.glass.break,animation:bow},\
    item_model="minecraft:ender_eye",\
    max_stack_size=2,\
    custom_data={eye_crystal:1b},\
] 1