item replace entity @s hotbar.1 with coal\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"盾",color:yellow,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"手持右键以免疫本回合所有伤害",color:white,bold:false,italic:true},\
            {text:"不可连续两回合进行本操作",color:red,bold:false,italic:true}\
        ],\
    item_model="minigame:defend",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b},\
    item_name="noDrop"]

#defend tag (-)
tag @s remove g1Defend
#cd -1
scoreboard players remove @s g1DefendCD 1