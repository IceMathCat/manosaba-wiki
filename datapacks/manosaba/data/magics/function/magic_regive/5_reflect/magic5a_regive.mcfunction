item replace entity @a[tag=regive5a] hotbar.6 with coal\
    [custom_name=\
        [\
            {text:"🪞",color:white,bold:false,italic:false},\
            {text:"折射",color:"#6ea5b6",bold:true,italic:false},\
            {text:"🪞",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"最大生命值-4，进入镜中世界，持续10秒",color:white,bold:false,italic:true},\
            {text:"持续时间期间，你会在地图对应位置产生其它玩家可见的粒子",color:white,bold:false,italic:true},\
            {text:"持续时间耗尽后，你将会传送到原地图的对应位置",color:white,bold:false,italic:true},\
            {text:"只有你可以进入镜中世界",color:white,bold:false,italic:true},\
            {text:"在持续时间内试图离开镜中世界会直接死亡",color:white,bold:false,italic:true},\
            {text:"魔力消耗:  80 MP",color:aqua,bold:false,italic:false},\
            {text:"冷却时间:  120 s",color:gold,bold:false,italic:false},\
            {text:""},\
        ],\
    item_model="magics:magic_5a",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]


tag @a remove regive5a