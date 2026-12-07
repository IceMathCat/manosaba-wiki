give @s copper_sword[\
    custom_name={\
        text:"练习木剑",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"钝拙近战","color":"#40436b"}],\
        ["",{"text":"4.5","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"1.6","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"也许是曾经某位练习剑术的前辈留下的木剑，即使蒙尘也无法掩盖其漂亮的纹理。","italic":false,"color":"gray"}]\
        ],\
    item_model="manosaba:wooden_sword",\
    !max_stack_size,\
    weapon={disable_blocking_for_seconds:2,item_damage_per_attack:1},\
    max_damage=7,\
    damage=0,\
    custom_data={blunt:1b},\
    item_name="weapon",\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    attribute_modifiers=[\
    {id:"manosaba:train_sword",amount:3.5,operation:"add_value",type:attack_damage,slot:"mainhand"},\
    {id:"manosaba:train_sword",type:attack_speed,amount:-2.4,operation:"add_value",slot:"mainhand"},\
    ]\
] 1