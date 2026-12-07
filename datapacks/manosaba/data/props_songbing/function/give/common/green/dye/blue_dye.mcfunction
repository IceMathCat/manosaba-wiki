give @s minecraft:oak_planks[\
    item_model="minecraft:blue_dye",\
    custom_name={\
        text:"蓝色颜料",\
        color:"green",\
        bold:true,italic:false\
    },\
        lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"暂时给予自身少量伤害吸收效果","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"拥有天赋「色彩大师」时，使用将其存入调色盘","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"蓝色的颜料，看着让人感觉如水一般温和","italic":false,"color":"gray"}],\
        ],\
    use_cooldown={seconds:1},\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty\
    },\
    max_stack_size=4,\
    custom_data={"blue_dye":1},\
] 1
