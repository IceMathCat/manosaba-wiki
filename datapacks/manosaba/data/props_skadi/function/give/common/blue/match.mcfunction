give @s minecraft:red_glazed_terracotta[\
    custom_name={\
        text:"火柴",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"副手拥有空火柴盒时使用可以丢出一个燃烧的火柴，造成0.1点火焰伤害","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"似乎也可以点燃某些东西...？","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[灼伤]：每次受伤都会额外附加伤害","italic":false,"color":"dark_gray"}],\      
        [{"text":"可合成：","bold":true,"italic":false,"color":"yellow"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"简易莫洛托夫(1/3)","italic":false,"color":"dark_green"}],\  
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"人类花了几十万年的造物正在你的掌心跳动。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"烧死她！烧死她！","color":"light_purple"}]\
        ],\
    consumable={\
    has_consume_particles:true,\
    consume_seconds:0.5,\
    sound:intentionally_empty,\
    animation:bow,\
    },\
    item_model="manosaba:match",\
    max_stack_size=16,\
    custom_data={match:1b},\
] 1



#manosaba:match