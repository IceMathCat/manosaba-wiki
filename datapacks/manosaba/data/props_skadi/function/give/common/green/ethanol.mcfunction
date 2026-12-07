give @s minecraft:black_glazed_terracotta[\
    custom_name={\
        text:"无水乙醇",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"丢出以创造一片酒精区域，可以被火柴点燃并对其上方目标每秒造成1.5点火焰伤害","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[灼伤]：每次受伤都会额外附加伤害","italic":false,"color":"dark_gray"}],\   
        [{"text":"可合成：","bold":true,"italic":false,"color":"yellow"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"简易莫洛托夫(1/3)","italic":false,"color":"dark_green"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"简易高爆烟雾弹(1/2)","italic":false,"color":"dark_green"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"是生活中最容易见到，也是用处多到无法想象的有机溶剂呢。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"小知识：无水乙醇的消毒效果其实并没有75%浓度的好","color":"light_purple"}]\
        ],\
    item_model="minecraft:potion",\
    potion_contents={custom_color:8647167},\
    tooltip_display={hidden_components:[potion_contents]},\
    max_stack_size=1,\
    custom_data={ethanol:1b},\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:0,\
    sound:intentionally_empty,\
    },\
] 1