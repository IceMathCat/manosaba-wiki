give @s feather[\
    custom_name={\
        text:"覆碳石砖",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"钝拙近战","color":"#40436b"}],\
        ["",{"text":"5.5","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"0.7","bold":true,"italic":false,"color":"red"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        ["",{"text":"-13% ","bold":true,"italic":false,"color":"red"},{"atlas":"minecraft:gui","sprite":"mob_effect/speed","italic":false,"color":"white"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"表面裹了一层黑乎乎的碳粉，似乎是哪里的炉砖。","italic":false,"color":"gray"}]\
        ],\
    item_model="manosaba:brick",\
    !max_stack_size,\
    weapon={disable_blocking_for_seconds:2,item_damage_per_attack:1},\
    max_damage=7,\
    damage=0,\
    custom_data={blunt:1b},\
    item_name="weapon",\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    attribute_modifiers=[\
    {id:"manosaba:carbonized_brick",amount:4.5,operation:"add_value",type:attack_damage,slot:"mainhand"},\
    {id:"manosaba:carbonized_brick",type:attack_speed,amount:-3.3,operation:"add_value",slot:"mainhand"},\
    {id:"manosaba:carbonized_brick",type:movement_speed,amount:-0.013,operation:"add_value",slot:"mainhand"},\
    ]\
] 1
