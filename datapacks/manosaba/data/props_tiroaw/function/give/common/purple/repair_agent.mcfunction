give @s minecraft:resin_clump[\
    item_model="manosaba:repair_agent",\
    custom_name={\
        text:"万用修补剂",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"修补一半另一手持有的物品的耐久（如果它没有完全损坏）","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一管神奇的胶水，散发着微弱的荧光。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"在完全损坏之前，它能修复所有东西","color":"light_purple"}]\
        ],\
    max_stack_size=2,\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:{sound_id:""}\
    },\
    custom_data={repair_agent:1}\
] 1