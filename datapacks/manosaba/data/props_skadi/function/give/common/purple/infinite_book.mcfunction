give @s minecraft:gunpowder[\
    custom_name={\
        text:"任意之书",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        {text:""},\
        {text:"书皮美丽的星空色，书页的材质似乎不是纸",color:white,bold:false,italic:true},\
        {text:"这本书没有标题，书皮的一角被某人用圆珠笔写着:",color:white,bold:false,italic:true},\
        {text:"“救赎之道，就在其中”",color:white,bold:false,italic:true},\
        {text:"使用后根据当前意志力提升/下降意志力",color:white,bold:false,italic:true},\
        {text:""},\
        {text:"书页似乎会根据玩家自适应其内容，但是你感觉它能干的不止于此...",color:dark_purple,bold:false,italic:true},\
        {text:"magic props",color:"red",bold:true,italic:true}\
    ],\
    use_cooldown={seconds:90,cooldown_group:"manosaba:infinite_book"},\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:0,\
    sound:intentionally_empty,\
    },\
    item_model="manosaba:infinite_book",\
    max_stack_size=1,\
    custom_data={infinite_book:1b},\
] 1
