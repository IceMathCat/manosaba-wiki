
give @s feather[\
    custom_name={\
        text:"粗树枝",\
        color:"gray",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"钝拙近战","color":"#40436b"}],\
        ["",{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"2.0","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一根结实的粗树枝，也许能用来防身","italic":false,"color":"gray"}]\
        ],\
    item_model="manosaba:branch",\
    !max_stack_size,\
    weapon={disable_blocking_for_seconds:2,item_damage_per_attack:1},\
    max_damage=6,\
    damage=0,\
    custom_data={blunt:1b},\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    attribute_modifiers=[\
    {id:"manosaba:branch",amount:2,operation:"add_value",type:attack_damage,slot:"mainhand"},\
    {id:"manosaba:branch",type:attack_speed,amount:-2,operation:"add_value",slot:"mainhand"},\
    ]\
] 1
