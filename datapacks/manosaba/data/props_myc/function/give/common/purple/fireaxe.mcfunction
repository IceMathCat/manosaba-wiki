give @s feather[\
    custom_name={\
        text:"消防斧",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"锐利近战","color":"#ff301a"}],\
        ["",{"text":"6.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"0.7","bold":true,"italic":false,"color":"red"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"有着厚重红漆的斧身，貌似被看守用于修剪作业...","italic":false,"color":"gray"}]\
        ],\
    item_model="manosaba:fireaxe",\
    !max_stack_size,\
    weapon={disable_blocking_for_seconds:2,item_damage_per_attack:1},\
    max_damage=20,\
    damage=0,\
    custom_data={sharp:1b},\
    item_name="weapon",\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    attribute_modifiers=[\
    {id:"manosaba:fireaxe",amount:5,operation:"add_value",type:attack_damage,slot:"mainhand"},\
    {id:"manosaba:fireaxe",type:attack_speed,amount:-3.3,operation:"add_value",slot:"mainhand"},\
    {id:"manosaba:fireaxe",type:movement_speed,amount:-0.015,operation:"add_value",slot:"mainhand"},\
    ]\
] 1