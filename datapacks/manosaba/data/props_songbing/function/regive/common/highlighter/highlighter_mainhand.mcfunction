item replace entity @a[tag=highlighter] weapon.mainhand with minecraft:gold_nugget[\
    item_model="manosaba:highlighter",\
    custom_name={\
        text:"画笔",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动天赋道具","color":"#00ffbf"}],\
        [{"text":"10.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"根据调色盘当前颜色，消耗颜料施放对应法术","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"给这座孤寂的监牢，留下绚丽的色彩！","italic":false,"color":"gray"}],\
        ],\
    use_cooldown={seconds:10},\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty\
    },\
    max_stack_size=1,\
    custom_data={"highlighter":1},\
] 1
tag @s remove highlighter