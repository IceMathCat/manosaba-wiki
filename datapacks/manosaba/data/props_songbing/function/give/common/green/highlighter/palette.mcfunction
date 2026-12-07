give @s minecraft:iron_nugget[\
    item_model="manosaba:palette",\
    custom_name={\
        text:"画家的调色盘",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
        lore=[\
        [{"text":"主动天赋道具","color":"#00ffbf"}],\
        [{"text":"1.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"修改画笔当前绘制的颜色","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"只属于你的调色盘","italic":false,"color":"gray"}],\
        ],\
    use_cooldown={seconds:1},\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty\
    },\
    max_stack_size=1,\
    custom_data={"palette":1},\
] 1
scoreboard players set @s yellow_dye_count 0
scoreboard players set @s red_dye_count 0
scoreboard players set @s blue_dye_count 0
scoreboard players set @s purple_dye_count 0