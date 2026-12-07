item replace entity @s container.0 with minecraft:open_eyeblossom[\
    item_model="manosaba:eye_of_prison_warden",\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name={\
        text:"典狱长之眼",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        {text:""},\
        {text:"透过它，你就能解锁典狱长眼中的世界",color:white,bold:false,italic:true},\
        "",\
        {text:"靠近雕像使用可重新部署，别弄丢了",color:gray,bold:false,italic:true},\
        {text:"weapon/magical props",color:"red",bold:true,italic:true}\
    ],\
    damage_resistant={types:"#is_fire"},\
    max_stack_size=1,\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:1,\
        sound:{\
            sound_id:"minecraft:block.amethyst_block.hit",\
            range:0,\
        }\
    },\
    custom_data={\
        monitor:2\
    }\
] 1 