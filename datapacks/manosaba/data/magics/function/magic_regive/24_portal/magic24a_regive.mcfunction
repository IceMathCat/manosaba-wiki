item replace entity @a[tag=regive24a] hotbar.6 with coal\
    [custom_name=\
        [\
            {text:"🌀",color:white,bold:false,italic:false},\
            {text:"传送门",color:"#ff9900",bold:true,italic:false},\
            {text:"🌀",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"在脚下释放传送门光点，下蹲在光点之间穿梭",color:white,bold:false,italic:true},\
            {text:"魔力消耗:  70 MP",color:aqua,bold:false,italic:false},\
            {text:"冷却时间:  3 s",color:gold,bold:false,italic:false}\
        ],\
    item_model="magics:magic_24a",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]

tag @a remove regive24a
