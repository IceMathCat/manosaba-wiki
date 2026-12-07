$item replace entity @s weapon.mainhand with minecraft:cactus_flower[\
    item_model="minecraft:lead",\
    custom_name={\
        text:"绳索",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"从背后勒住1格范围内的玩家可以控制他，每2秒造成6点窒息伤害；使用期间会消耗饱食度（饱食度≤3则无法使用）","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"似乎是趁手的杀人工具，可以从背后勒住别人，直至窒息而亡...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"窒息 play（","color":"light_purple"}]\    
        ],\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:2147483647\
    },\
    max_stack_size=1,\
    max_damage=8,\
    damage=$(damage)\
]
