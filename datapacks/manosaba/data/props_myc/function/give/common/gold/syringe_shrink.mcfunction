give @s minecraft:ghast_tear[\
    custom_name={\
        text:"筋骨缩注射剂",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用后30秒内体型大幅缩小","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"缘点科技研发的实验用生物制剂，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"据说该项目是以无毒游蛇的受惊表现为灵感。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"JGS-4r 0.3μg","color":"light_purple"}]\
        ],\
    consumable={consume_seconds:0.5,has_consume_particles:false,sound:intentionally_empty,animation:bow},\
    item_model="manosaba:syringe_red",\
    !max_stack_size,\
    custom_data={syringe_shrink:1b},\
] 1