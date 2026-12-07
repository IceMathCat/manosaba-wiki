item replace entity @a[tag=compass] weapon.mainhand with minecraft:compass[\
    item_model="minecraft:compass",\
    custom_name={\
        text:"追溯指针",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
        lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"120.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"右键使用以刷新指针方向","italic":false,"color":"blue"}],\
        ["",{"text":"     ","italic":false,"color":"dark_aqua"},{"text":"下蹲使用时选定追踪的目标","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一枚小小的指南针，似乎会被魔法少女们的气息所吸引……","italic":false,"color":"gray"}],\
        ],\
    use_cooldown={seconds:1},\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty\
    },\
    max_stack_size=1,\
    custom_data={"compass":1},\
] 1
function props_rain:effection/compass/mainhand_track with storage props_rain:compass