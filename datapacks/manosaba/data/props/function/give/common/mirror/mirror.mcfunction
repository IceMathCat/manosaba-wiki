give @s minecraft:quartz[\
    item_model="manosaba:mirror",\
    custom_name={\
        text:"镜子",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"警告：使用该道具的最坏后果是死亡。除非你知道自己在干什么，请不要使用。","color":"red"}],\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"1.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"每人可以使用3次，每次使用分别获得10、15、20秒隐身；第4次使用将会杀死你","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"十分精致的镜子，其中仿佛可以窥见死亡...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"那么代价是什么呢？","color":"light_purple"}]\    
        ],\
    max_stack_size=1,\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:"minecraft:block.amethyst_cluster.step"\
    },\
    use_cooldown={\
        cooldown_group:"mirror",\
        seconds:1\
    }\
]