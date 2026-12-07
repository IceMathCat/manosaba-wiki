give @s minecraft:exposed_copper[\
    item_model="manosaba:wooden_prison_warden",\
    custom_name={\
        text:"典狱长雕像",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        {text:""},\
        {text:"摆放在桌子上的雕像，似乎重心不稳",color:white,bold:false,italic:true},\
        "",\
        {text:"典狱长的视角会是什么样子呢？",color:gray,bold:false,italic:true},\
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
] 1 