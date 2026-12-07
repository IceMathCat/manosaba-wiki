give @s minecraft:ghast_tear[\
    custom_name={\
        text:"[AR]-TiCl₄(l)",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"丢出以创造一个半径5米的酸性致盲烟雾，每秒对其中的玩家造成1点火焰伤害","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[灼伤]：每次受伤都会额外附加伤害","italic":false,"color":"dark_gray"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一瓶分析纯四氯化钛,为什么会出现在这?","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"四氯化钛在空气中会剧烈水解...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"天津万正","color":"light_purple"}]\
        ],\
    consumable={consume_seconds:0,has_consume_particles:false,sound:intentionally_empty,animation:bow},\
    item_model="minecraft:brown_candle",\
    !max_stack_size,\
    custom_data={ticl4:1b},\
] 1