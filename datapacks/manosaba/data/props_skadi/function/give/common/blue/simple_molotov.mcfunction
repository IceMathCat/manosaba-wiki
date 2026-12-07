give @s minecraft:gunpowder[\
    custom_name={\
        text:"简易莫洛托夫",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"副手拥有空火柴盒时使用时较高速地丢出以创造一片火焰区域，对其上方目标每秒造成1.5点火焰伤害","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[灼伤]：每次受伤都会额外附加伤害","italic":false,"color":"dark_gray"}],\   
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"变革的象征，也是混沌的开始。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"其实莫洛托夫鸡尾酒里装的是汽油哦","color":"light_purple"}]\
        ],\
    item_model="manosaba:simple_molotov",\
    potion_contents={custom_color:8647167},\
    tooltip_display={hidden_components:[potion_contents]},\
    max_stack_size=1,\
    custom_data={simple_molotov:1b},\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:1,\
    sound:intentionally_empty,\
    animation:bow,\
    },\
] 1