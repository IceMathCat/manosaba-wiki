$give @s minecraft:bell[\
    item_model="manosaba:doll",\
    custom_name={\
        text:"巫毒娃娃",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"被动道具","color":"#00ffbf"}],\
        [{"text":"被动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"当你死亡时，玩家 $(name) 也会死亡","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"造型奇怪的娃娃，散发着邪恶的气息...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"哎呀……","color":"light_purple"}]\    
        ],\
    max_stack_size=1,\
    custom_data={doll:$(num)},\
]