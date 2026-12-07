give @s minecraft:ghast_tear[\
    custom_name={\
        text:"疗康宁注射剂",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得35秒生命恢复I，意志力上升","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"镇静类药物与疗康清的复方制剂，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"能够在促进自修复的同时缓解心理压力。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"LKN-2r 0.5μg","color":"light_purple"}]\
        ],\
    consumable={consume_seconds:0.5,has_consume_particles:false,sound:intentionally_empty,animation:bow,on_consume_effects:[{type:apply_effects,effects:[{id:regeneration,duration:700,amplifier:0,show_icon:false,show_particles:false}]}]},\
    item_model="manosaba:syringe_purple",\
    !max_stack_size,\
    custom_data={syringe_lkn2r:1b},\
] 1