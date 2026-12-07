item replace entity @s hotbar.0 with coal\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"集",color:light_purple,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"手持右键以积攒一层攻击层数",color:white,bold:false,italic:true},\
            {text:"若被攻击命中则会丢失所有攻击层数",color:red,bold:false,italic:true}\
        ],\
    item_model="minigame:accumulate",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b},\
    item_name="noDrop"]