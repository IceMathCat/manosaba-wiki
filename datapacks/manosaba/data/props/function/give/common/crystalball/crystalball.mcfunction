give @s minecraft:bell[\
    item_model="manosaba:crystalball",\
    custom_name={\
        text:"水晶球",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"3.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使6格内的所有玩家获得15秒发光","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"蕴含魔力的水晶球，附近的一切都将无处遁形。","italic":false,"color":"gray"}],\
        ],\
    max_stack_size=1,\
    consumable={\
        animation:"none",\
        consume_seconds:0.6,\
        has_consume_particles:false,\
        sound:"minecraft:block.amethyst_cluster.step"\
    },\
    use_cooldown={\
        cooldown_group:"crystalball",\
        seconds:3\
    }\
]