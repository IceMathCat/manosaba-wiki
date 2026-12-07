item replace entity @a[tag=regive5b] hotbar.7 with coal\
    [custom_name=\
        [\
            {text:"🪞",color:white,bold:false,italic:false},\
            {text:"衍射",color:"#5314ff",bold:true,italic:false},\
            {text:"🪞",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"被动",color:"dark_purple",bold:true,italic:false},\
            {text:"使用通常术时不再失去最大生命值，持续时间延长至20秒",color:yellow,bold:false,italic:true},\
            {text:"镜中世界中会以粒子的形式显示地图内所有存活玩家的相对位置",color:yellow,bold:false,italic:true},\
            {text:"离开镜中世界后，获得3秒力量I，隐身，速度I",color:yellow,bold:false,italic:true},\
        ],\
    item_model="magics:magic_5b",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]


scoreboard players set @s cd2 6666

tag @a remove regive5b