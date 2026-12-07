give @s minecraft:ghast_tear[\
    custom_name={\
        text:"疗康清注射剂",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"立刻恢复8点生命值，获得9秒反胃","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"疗康清注射剂的速效剂型，能够在极短的时间内使伤口愈合，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"不过负荷较大，头晕是正常的...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"LKQ-3r 0.3μg","color":"light_purple"}]\
        ],\
    consumable={consume_seconds:0.5,has_consume_particles:false,sound:intentionally_empty,animation:bow,on_consume_effects:[{type:apply_effects,effects:[{id:instant_health,duration:1,amplifier:1,show_icon:false,show_particles:false},{id:nausea,duration:180,amplifier:1,show_icon:false,show_particles:false}]}]},\
    item_model="manosaba:syringe_green",\
    !max_stack_size,\
    custom_data={syringe:1b},\
] 1