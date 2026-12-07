item replace entity @a[tag=beethoven] weapon.mainhand with minecraft:blue_dye[\
    item_model="manosaba:beethoven",\
    custom_name={\
        text:"「贝多芬」",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"20.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得5秒力量I","italic":false,"color":"blue"}],\
        [{"text":"可合成：","bold":true,"italic":false,"color":"yellow"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"艺术大师(1/2)","italic":false,"color":"dark_green"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"热爱音乐的画笔，敢于拒绝命运的画笔，挚友为它取名「贝多芬」。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"“我热爱谱写,我热爱自由,我将以灵感演奏”，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"奏响高歌,振奋人心,你觉得它的满腔热血似曾相识...","italic":false,"color":"gray"}]\    
        ],\
    use_cooldown={seconds:20},\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty,\
        },\
    max_stack_size=1,\
    custom_data={"beethoven":1},\
] 1
function props_mtiao:effection/beauty/beethoven_remove