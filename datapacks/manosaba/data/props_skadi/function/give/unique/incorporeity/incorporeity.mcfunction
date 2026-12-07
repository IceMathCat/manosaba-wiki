give @s minecraft:gunpowder[\
    item_name="unique",\
    custom_name={\
        text:"灵体碎片",\
        color:"red",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"独特主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"使用后基础最大生命值和生命值不会高于4，无法获得伤害吸收","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"你只会受到窒息伤害和来自玩家的伤害，来自玩家的伤害都强制变为1点","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"你免疫任何最大生命值惩罚，你也无法获得最大生命值增益","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"抵消致命伤害类道具不会生效","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"它散发的光芒扭曲了附近的空间，似乎是被拖入镜中世界的不幸灵魂变成的。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"它没有形体和质量，只能靠想象力停留在你的视野中。倘若让其与身体融合...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"获得3层无实体（bushi","color":"light_purple"}]\    
        ],\
    consumable={\
    has_consume_particles:true,\
    consume_seconds:10,\
    sound:block.chorus_flower.grow,\
    animation:bow,\
    },\
    item_model="minecraft:echo_shard",\
    max_stack_size=1,\
    custom_data={incorporeity:1b},\
] 1