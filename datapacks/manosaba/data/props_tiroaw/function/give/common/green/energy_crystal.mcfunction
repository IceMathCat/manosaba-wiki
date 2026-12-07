give @p minecraft:glowstone[\
    custom_name={\
        text:"能量水晶",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"材料","color":"#69ff24"}],\
        [{"text":"可合成：","bold":true,"italic":false,"color":"yellow"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"传送锚(1/2)","italic":false,"color":"dark_green"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"防御矩阵(1/2)","italic":false,"color":"dark_green"}],\    
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一块散发着黄色光芒的晶体。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"魔法能量，震撼人心","color":"light_purple"}]\
        ],\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:{sound_id:""}\
    },\
    use_cooldown={seconds:0.5,cooldown_group:energy_props},\
    max_stack_size=8,\
] 1