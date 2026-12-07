give @s flint[\
    custom_name={\
        text:"锐利石子",\
        color:"gray",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"锐利近战","color":"#ff301a"}],\
        ["",{"text":"1.7","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"边缘较为锋利的石子，像是被人刻意打磨过","italic":false,"color":"gray"}]\
        ],\
    item_model="minecraft:flint",\
    custom_data={sharp:1b},\
    !max_stack_size,\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    attribute_modifiers=[\
    {id:"manosaba:flint",amount:0.7,operation:"add_value",type:attack_damage,slot:"mainhand"},\
    {id:"manosaba:flint",type:attack_speed,amount:-1,operation:"add_value",slot:"mainhand"},\
    ]\
] 1
