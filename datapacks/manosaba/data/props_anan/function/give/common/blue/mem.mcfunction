give @s minecraft:nether_star[\
    item_model="manosaba:mem",\
    custom_name={text:"魔女的记忆碎片",color:"blue",bold:true},\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"向5格以内的最近的玩家施加伪造压力值，持续60秒","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"它由破碎的记忆凝成，投映出并非真实的倒影。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"碎片不说谎…它只是在回忆。但回忆本身，就足以让真相面目全非。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"至于谁被记住、谁被遗忘，它不选择。","italic":false,"color":"gray"}],\
        ],\
    max_stack_size=1,\
    custom_data={memory:1},\
    consumable={\
        animation:"bow",\
        consume_seconds:1,\
        has_consume_particles:false,\
        sound:"intentionally_empty"\
    }\
] 1
return 0
data modify entity @s SelectedItem.components."minecraft:item_model" set from entity @s Inventory[0].id