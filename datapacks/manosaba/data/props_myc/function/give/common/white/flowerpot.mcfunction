give @s feather[\
    custom_name={\
        text:"花盆",\
        color:"gray",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"钝拙近战","color":"#40436b"}],\
        ["",{"text":"5.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"0.3","bold":true,"italic":false,"color":"red"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        ["",{"text":"-8% ","bold":true,"italic":false,"color":"red"},{"atlas":"minecraft:gui","sprite":"mob_effect/speed","italic":false,"color":"white"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"宅邸中精美的装饰花盆，较为沉重，但看起来十分易碎","italic":false,"color":"gray"}]\
        ],\
    item_model="manosaba:flowerpot",\
    !max_stack_size,\
    weapon={disable_blocking_for_seconds:5,item_damage_per_attack:1},\
    max_damage=2,\
    damage=0,\
    custom_data={blunt:1b},\
    tooltip_display={hidden_components:[attribute_modifiers]},\    
    attribute_modifiers=[\
    {id:"manosaba:flower_pot",amount:4,operation:"add_value",type:attack_damage,slot:"mainhand"},\
    {id:"manosaba:flower_pot",type:attack_speed,amount:-3.7,operation:"add_value",slot:"mainhand"},\
    {id:"manosaba:flower_pot",type:movement_speed,amount:-0.008,operation:"add_value",slot:"mainhand"}]\
] 1