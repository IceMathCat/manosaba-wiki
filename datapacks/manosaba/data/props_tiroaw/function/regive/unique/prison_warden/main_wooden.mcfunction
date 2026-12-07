#execute as @s if function props_tiroaw:effection/deny/wooden_prison_warden run return fail
tellraw @s [{"text":"雕像轻微颤动，你的眼中逐渐出现了另一个视野...","color":"red"}]
item replace entity @s weapon.mainhand with minecraft:waxed_exposed_copper[\
    item_model="manosaba:wooden_prison_warden",\
    custom_name={\
        text:"典狱长雕像",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        {text:""},\
        {text:"被血液激活的雕像，放置后可以变为定点监控",color:white,bold:false,italic:true},\
        "",\
        {text:"好矮",color:gray,bold:false,italic:true},\
        {text:"weapon/magical props",color:"red",bold:true,italic:true}\
    ],\
    damage_resistant={types:"#is_fire"},\
    max_stack_size=1,\
    attribute_modifiers=[\
        {\
            amount:2,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_damage"\
        },\
        {\
            amount:2,\
            type:"minecraft:attack_damage",\
            slot:"offhand",\
            operation:"add_value",\
            id:"props:base_attack_damage"\
        },\
    ],\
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
        monitor:1\
    }\
] 1 
#tag @s add has_prison_warden