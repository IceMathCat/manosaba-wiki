give @s minecraft:ghast_tear[\
    custom_name={\
        text:"疗康清注射剂",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得15秒生命恢复II和抗性提升I","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"缘点科技研发的医疗用生物制剂，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"能够在一定时间内激活机体的自修复潜能。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"LKQ-3r 0.05μg","color":"light_purple"}]\
        ],\
    consumable={consume_seconds:0.5,has_consume_particles:false,sound:intentionally_empty,animation:bow,on_consume_effects:[{type:apply_effects,effects:[{id:regeneration,duration:300,amplifier:1,show_icon:false,show_particles:false},{id:resistance,duration:300,amplifier:0,show_icon:false,show_particles:false}]}]},\
    item_model="manosaba:syringe_green",\
    !max_stack_size,\
    custom_data={syringe:1b},\
] 1