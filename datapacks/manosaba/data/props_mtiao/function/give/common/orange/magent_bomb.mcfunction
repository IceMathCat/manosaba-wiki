give @s endermite_spawn_egg[\
    custom_name={text:"磁吸感应炸弹",color:"gold",bold:true},\
    item_model="magent_bomb",\
    lore=[\
        {text:"放置5秒后启动",color:"gray"},\
        {text:"靠近触发电击爆炸",color:"yellow"}\
    ],\
    max_stack_size=1,\
    entity_data={\
        id:"armor_stand",\
        Tags:["magnet_bomb_marker","host"],\
        data:{\
            owner_num: 0,\
        },\
        Invisible:1b,\
        Silent:1b\
    },\
    custom_data={"magent":1},\
    can_place_on={}\
] 1