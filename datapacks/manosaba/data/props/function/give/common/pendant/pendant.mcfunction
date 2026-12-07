give @s minecraft:bell[\
    item_model="manosaba:pendant",\
    custom_name={\
        text:"水晶吊坠",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"魔力值+100，意志力小幅降低，与一名随机玩家（包括自己）互换位置","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"具有魔力的水晶吊坠，打碎后可以释放其蕴含的魔力。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"打碎后可能会发生奇怪的事情","color":"light_purple"}]\    
        ],\
    max_stack_size=1,\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:"minecraft:block.amethyst_cluster.break"\
    }\
]