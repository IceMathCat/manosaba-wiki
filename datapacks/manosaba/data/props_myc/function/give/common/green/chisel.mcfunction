give @s feather[\
    custom_name={\
        text:"凿刻刀",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"锐利近战","color":"#ff301a"}],\
        ["",{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"2.5","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.5","bold":true,"italic":false,"color":"red"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"画室中用于石膏雕塑的凿刻刀，前端锋利。","italic":false,"color":"gray"}]\
        ],\
    item_model="manosaba:chisel",\
    !max_stack_size,\
    weapon={item_damage_per_attack:1},\
    max_damage=6,\
    damage=0,\
    custom_data={sharp:1b},\
    item_name="weapon",\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    attribute_modifiers=[\
    {id:"manosaba:chisel",amount:2,operation:"add_value",type:attack_damage,slot:"mainhand"},\
    {id:"manosaba:chisel",type:attack_speed,amount:-1.5,operation:"add_value",slot:"mainhand"},\
    {id:"manosaba:chisel",type:entity_interaction_range,amount:-1.5,operation:"add_value",slot:"mainhand"}]\
] 1

