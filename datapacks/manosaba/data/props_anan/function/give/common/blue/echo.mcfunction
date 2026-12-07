give @s minecraft:netherite_ingot[\
    item_model="manosaba:echo",\
    custom_name={text:"观测水晶",color:"blue",bold:true},\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用后部署观测水晶，持续检测并记录周围经过的玩家；60秒后生成含有记录结果的证物","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一个受害者，一个无辜者或是一位凶手，在它的晶格之中并无差别。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"它不做判断，只做记录。至于那个名字意味着什么，它不关心。","italic":false,"color":"gray"}],\
        ],\
    max_stack_size=1,\
    custom_data={echo:1},\
    consumable={\
        animation:"bow",\
        consume_seconds:1,\
        has_consume_particles:false,\
        sound:"intentionally_empty"\
    }\
] 1




