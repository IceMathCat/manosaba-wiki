item replace entity @a[tag=CreativeAIDestroyed] weapon.mainhand with netherite_sword[\
    item_model="manosaba:destructive_ai",\
    custom_name=[\
        {"text":"毁灭性AI","bold":true,"italic":false,"color":"red"}],\
    lore=[\
        [{"text":"锐利近战","color":"#ff301a"}],\
        ["",{"text":"6.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","italic":false,"color":"#ff2e2e"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.6","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"它卸下了所有跟帮助人类有关的模块。","italic":false,"color":"gray"}],\
        ["",{"text":"    ","italic":false,"color":"yellow"},{"text":"剑刃由内存条和固态硬盘重组而成，十分锋利。","italic":false,"color":"gray"}],\
        ["",{"text":"    ","italic":false,"color":"yellow"},{"text":"逆模因圣剑（雾。","color":"light_purple"}]\
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\ 
    attribute_modifiers=[\
        {type:attack_damage,amount:5,slot:mainhand,operation:add_value,id:"1777702797298"},\
        {type:attack_speed,amount:-2.4,slot:mainhand,operation:add_value,id:"1777702797299"}],\
    max_damage=10,custom_data={sharp:1b}\
    ]
tag @a remove CreativeAIDestroyed