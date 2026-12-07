item replace entity @a[tag=killer_tracker] weapon.mainhand with minecraft:red_stained_glass[\
    item_model="manosaba:killer_tracker",\
    custom_name={\
        text:"染血的铃铛",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动天赋道具","color":"#00ffbf"}],\
        [{"text":"90.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"在尸体附近长按使用，获知凶手当前距离你的大致距离","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"家传的铃铛，上面有不知何时留下的血迹……","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"轻轻摇动的话……似乎可以听到来自远处的回声？","italic":false,"color":"gray"}],\    
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"很近？很近是有多近？","color":"light_purple"}]\    
        ],\
    use_cooldown={seconds:90},\
    consumable={\
        animation:bow,\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:intentionally_empty\
    },\
    max_stack_size=1,\
    custom_data={"killer_tracker":1},\
] 1

tag @a remove killer_tracker