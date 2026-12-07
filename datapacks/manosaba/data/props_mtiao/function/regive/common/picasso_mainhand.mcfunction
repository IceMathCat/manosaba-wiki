item replace entity @a[tag=picasso] weapon.mainhand with minecraft:red_dye[\
    item_model="manosaba:picasso",\
    custom_name={\
        text:"「毕加索」",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"20.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得5秒速度II","italic":false,"color":"blue"}],\
        [{"text":"可合成：","bold":true,"italic":false,"color":"yellow"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"艺术大师(1/2)","italic":false,"color":"dark_green"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"热爱绘画的长笛，敢于拒绝命运的长笛，挚友为它取名「毕加索」。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"“我热爱描绘,我热爱自由,我将以音符执笔”，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"改写现实,激励人心,你觉得它的澎湃心潮似曾相识...","italic":false,"color":"gray"}]\    
        ],\
    use_cooldown={seconds:20},\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty,\
        },\
    max_stack_size=1,\
    custom_data={"picasso":1},\
] 1
function props_mtiao:effection/beauty/picasso_remove