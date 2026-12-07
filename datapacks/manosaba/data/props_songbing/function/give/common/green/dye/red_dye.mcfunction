give @s minecraft:acacia_planks[\
    item_model="minecraft:red_dye",\
    custom_name={\
        text:"红色颜料",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        {text:""},\
        {text:"红色的颜料，白的发亮",color:white,bold:false,italic:true},\
        {text:"使用时消耗，可以将颜料涂抹在最近的人身上令其短暂发光",color:white,bold:false,italic:true},\
        {text:""},\
        {text:"拥有天赋「笔绘丹青」时，使用将其存入调色盘",color:gray,bold:false,italic:true},\
        {text:"magic props",color:"red",bold:true,italic:true}\
    ],\
    use_cooldown={seconds:1},\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty\
    },\
    max_stack_size=1,\
    custom_data={"red_dye":1},\
] 1
