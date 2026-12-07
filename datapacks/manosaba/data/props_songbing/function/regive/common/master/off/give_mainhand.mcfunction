$item replace entity @s weapon.mainhand with \
minecraft:archer_pottery_sherd[\
    item_model="manosaba:eastern_master_off",\
    custom_name={\
        text:"东方宗师(关)",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"10.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"开启并获得15秒速度II、跳跃提升III、伤害吸收II；开启后手持会持续消耗耐久","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"来自神秘东方的古籍，似乎是不同著作的集大成者，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"将不同的战略融会贯通，方能成就宗师。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"Be water,my friend.","color":"light_purple"}]\    
        ],\
    max_stack_size=1,\
    max_damage=45,\
    damage=$(damage),\
    consumable={\
        animation:brush,\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:intentionally_empty,\
        },\
    use_cooldown={\
        cooldown_group:"eastern",\
        seconds:10\
    }\
]

