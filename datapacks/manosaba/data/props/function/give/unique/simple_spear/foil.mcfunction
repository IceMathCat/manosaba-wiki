give @s minecraft:copper_sword[\
    item_model="manosaba:foil",\
    custom_name={\
        text:"配剑",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"锐利近战","color":"#ff301a"}],\
        ["",{"text":"4.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.6","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"保养的很好，剑刃锋利，可以轻易穿刺怪物的胸膛。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"蕾雅随身携带的佩剑","color":"light_purple"}]\
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\    
    attribute_modifiers=[\
    {id:"manosaba:foil",amount:4,operation:"add_value",type:attack_damage,slot:"mainhand"},\
    {id:"manosaba:foil",type:attack_speed,amount:-2.4,operation:"add_value",slot:"mainhand"},\
    ],\
    max_stack_size=1,\
    max_damage=6,custom_data={sharp:1b},\
    blocks_attacks={\
        block_delay_seconds:0.2,bypassed_by:"#props:bypasses_foil",\
        block_sound:{sound_id:"minecraft:item.shield.block"},\
        item_damage:{base:-0.1,factor:0.8,threshold:0}\
    }\
]


