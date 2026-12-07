item replace entity @s hotbar.2 with coal\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"波",color:aqua,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"手持右键以向前发射出一道光波",color:white,bold:false,italic:true},\
            {text:"命中敌人将使其受到与你『集』层数相同的伤害",color:gray,bold:false,italic:true}\
        ],\
    item_model="minigame:attack",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b},\
    item_name="noDrop"]