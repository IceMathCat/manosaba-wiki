give @s minecraft:ghast_tear[\
    custom_name={\
        text:"疗康清注射剂",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得22.5秒生命恢复I","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"疗康清注射剂的民用低效缓释剂型，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"能够在一定时间内小幅激活机体的自修复潜能。","italic":false,"color":"gray"}]\
        ],\
    consumable={consume_seconds:0.5,has_consume_particles:false,sound:intentionally_empty,animation:bow,on_consume_effects:[{type:apply_effects,effects:[{id:regeneration,duration:450,amplifier:0,show_icon:false,show_particles:false}]}]},\
    item_model="manosaba:syringe_green",\
    !max_stack_size,\
    custom_data={syringe:1b},\
] 1