give @s minecraft:ghast_tear[\
    custom_name={\
        text:"肌利壮注射剂",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得10秒力量I和速度I","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"肌利壮注射剂的专业剂型，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"能够短时间提升肌肉收缩力。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"JLZ-1r 0.5μg","color":"light_purple"}]\
        ],\
    consumable={consume_seconds:0.5,has_consume_particles:false,sound:intentionally_empty,animation:bow,on_consume_effects:[{type:apply_effects,effects:[{id:strength,duration:200,amplifier:0,show_icon:false,show_particles:false},{id:speed,duration:200,amplifier:0,show_icon:false,show_particles:false}]}]},\
    item_model="manosaba:syringe_yellow",\
    !max_stack_size,\
    custom_data={syringe:1b},\
] 1