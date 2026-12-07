give @s minecraft:gunpowder[\
    custom_name={\
        text:"简易炸药",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用后在原地布置，被丢出的火柴点燃后立即爆炸并对附近3格内的玩家造成6点火焰伤害","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[灼伤]：每次受伤都会额外附加伤害","italic":false,"color":"dark_gray"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"强氧化剂和可燃物的组合那可太有力气了。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"氯磷好汉","color":"light_purple"}]\
        ],\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:2,\
    sound:intentionally_empty,\
    animation:bow,\
    },\
    item_model="manosaba:simple_explosive",\
    max_stack_size=1,\
    custom_data={simple_explosive:1b},\
] 1

#manosaba:simple_explosive