give @s blaze_rod[\
    custom_name={\
        text:"烛台",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"钝拙近战","color":"#40436b"}],\
        ["",{"text":"5.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"0.8","bold":true,"italic":false,"color":"red"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        ["",{"text":"-16% ","bold":true,"italic":false,"color":"red"},{"atlas":"minecraft:gui","sprite":"mob_effect/speed","italic":false,"color":"white"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"宅邸中四处可见的老式烛台，分量很沉，似乎还比较趁手。","italic":false,"color":"gray"}]\
        ],\
    item_model="manosaba:candlestand",\
    !max_stack_size,\
    weapon={disable_blocking_for_seconds:5,item_damage_per_attack:1},\
    max_damage=4,\
    damage=0,\
    custom_data={blunt:1b},\
    item_name="weapon",\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    attribute_modifiers=[\
    {id:"manosaba:candle_stand",amount:4,operation:"add_value",type:attack_damage,slot:"mainhand"},\
    {id:"manosaba:candle_stand",type:attack_speed,amount:-3.2,operation:"add_value",slot:"mainhand"},\
    {id:"manosaba:candle_stand",type:movement_speed,amount:-0.016,operation:"add_value",slot:"mainhand"}]\
] 1