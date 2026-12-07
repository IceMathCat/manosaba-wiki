give @s minecraft:feather[\
    custom_name={\
        text:"肾上腺素注射剂",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得10秒速度II、夜视和抗性提升I","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一支肾上腺素一体式注射针...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"你渴望力量吗？","color":"light_purple"}]\
        ],\
    consumable={consume_seconds:0.6,has_consume_particles:false,sound:intentionally_empty,animation:bow,on_consume_effects:[{type:apply_effects,effects:[{id:speed,duration:200,amplifier:1,show_icon:false,show_particles:false},{id:night_vision,duration:200,amplifier:1,show_icon:false,show_particles:false},{id:resistance,duration:200,amplifier:0,show_icon:false,show_particles:false},]}]},\
    item_model="manosaba:syringe_blue",\
    !max_stack_size,\
    custom_data={syringe:1b},\
] 1
