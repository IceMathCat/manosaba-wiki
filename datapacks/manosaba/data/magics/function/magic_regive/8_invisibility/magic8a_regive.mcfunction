item replace entity @a[tag=regive8a] hotbar.6 with coal\
    [custom_name=\
        [\
            {text:"▣",color:white,bold:false,italic:false},\
            {text:"微步",color:"#cfcfcf",bold:true,italic:false},\
            {text:"▣",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"短暂隐身并加速",color:white,bold:false,italic:true},\
            {text:"魔力消耗:  20 MP",color:aqua,bold:false,italic:false},\
            {text:"冷却时间:  10 s",color:gold,bold:false,italic:false},\
            {text:""},\
            {text:"被动",color:"dark_purple",bold:true,italic:false},\
            {text:"如果你已经拥有隐身则改为使用后获得获得1 s速度IV",color:yellow,bold:false,italic:true},\
        ],\
    item_model="magics:magic_8a",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]

tag @a remove regive8a