give @s minecraft:bell[\
    item_model="manosaba:tarot_0",\
    custom_name={\
        text:"塔罗牌",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"警告：使用该道具有12.5%的概率死亡。除非你知道自己在干什么，请不要使用。","color":"red"}],\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"4.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"触发一个随机的塔罗牌效果","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"「信则其有，疑则其无」","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"有兴趣的话我也可以给你们占卜哦♡","color":"light_purple"}]\    
        ],\
    max_stack_size=1,\
    max_damage=8,\
    damage=0,\
    consumable={\
        consume_seconds:0,\
        has_consume_particles:false,\
        sound:"minecraft:block.amethyst_cluster.step"\
    },\
    use_cooldown={\
        cooldown_group:"tarot",\
        seconds:4\
    }\
]