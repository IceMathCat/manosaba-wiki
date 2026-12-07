give @p minecraft:exposed_copper_chain[\
    item_model="manosaba:standing",\
    custom_name={\
        text:"假人",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"原地生成一个4点血量的假人，可以骗过查寝的看守","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"缝上了外套的假人，远看与真人无异","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"其上附着的魔法似乎发生了某种变化","color":"light_purple"}]\
    ],\
    max_stack_size=1,\
    max_damage=1,\
    damage=0,\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:{\
            sound_id:"minecraft:block.amethyst_block.hit",\
            range:0,\
        }\
    },\
    custom_data={\
        standing:2\
    }\
] 1