item replace entity @a[tag=master_a] weapon.mainhand with minecraft:purple_dye[\
    item_model="manosaba:master",\
    custom_name={\
        text:"「杰作」",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"60.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得10秒力量I、速度I、伤害吸收III和抗性提升I","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"那场暴雨它们跃下高台,不谋而合,彼此搀扶,互相欣赏。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"“我们志同道合,我们诠释自由,我们绝不妥协”","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"拥有反抗命运的些微力量...","italic":false,"color":"gray"}]\    
        ],\
    use_cooldown={seconds:60},\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty\
    },\
    max_stack_size=1,\
    custom_data={"master":1},\
] 1
function props_mtiao:effection/beauty/master_remove
