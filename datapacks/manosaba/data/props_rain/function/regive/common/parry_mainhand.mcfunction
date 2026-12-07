item replace entity @a[tag=parry] weapon.mainhand with minecraft:white_stained_glass[\
    item_model="manosaba:parry",\
    custom_name={\
        text:"残破的圆盾",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"5.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"1秒内可以格挡伤害，未成功格挡时，僵直1秒；若伤害≥20则该道具损坏","italic":false,"color":"blue"}],\
        ["",{"text":"     ","italic":false,"color":"dark_aqua"},{"text":"拥有天赋「守护之意」时成功格挡后可以缴械并晕眩攻击者，自身获得4秒速度II","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一块被遗弃在囚牢角落、不知哪位受难前辈遗留下来的破旧盾牌，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"没有华丽的外表，但当你举起它时，还能感知到其上魔法的流动。","italic":false,"color":"gray"}]\    
        ],\
    use_cooldown={seconds:5},\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty\
    },\
    max_stack_size=1,\
    custom_data={"parry":1},\
] 1

tag @a remove parry