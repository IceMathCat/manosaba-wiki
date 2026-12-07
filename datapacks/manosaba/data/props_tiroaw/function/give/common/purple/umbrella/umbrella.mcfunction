give @p minecraft:waxed_exposed_copper_door[\
    item_model="manosaba:umbrella",\
    custom_name={\
        text:"雨伞",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"手持时额外获得4护甲值，使用时获得缓降","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一把造型奇特的雨伞，部分伞骨被木棍替换，伞面斑驳","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"修好后似乎激活了某种残余的魔法？","color":"light_purple"}]\
        ],\
    consumable={\
        animation:"spyglass",\
        has_consume_particles:false,\
        consume_seconds:32767,\
        sound:{\
            sound_id:"",\
            range:0,\
        }\
    },\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    attribute_modifiers=[\
        {\
            amount:4,\
            type:"minecraft:armor",\
            operation:"add_value",\
            id:"props:base_defence"\
        },\
    ],\
    max_stack_size=1,\
    max_damage=2,\
    damage=0,\
    custom_data={\
        umbrella:1\
    }\
] 1