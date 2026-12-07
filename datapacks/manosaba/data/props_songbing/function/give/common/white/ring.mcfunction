give @s minecraft:arms_up_pottery_sherd[\
    item_model="manosaba:ring",\
    custom_name={\
        text:"戒指",\
        color:"white",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"立刻恢复1点生命值","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"朴素的戒指，没有任何装饰。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"想起喜欢的人，好像内心得到了治愈。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"可以送给你相信的那个她","color":"light_purple"}],\
        ],\
    max_stack_size=1,\
    custom_data={ring:1},\
    consumable={\
        animation:brush,\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty,\
        on_consume_effects:[{\
            type:apply_effects,\
            effects:[{\
                id:regeneration,\
                show_particles:false,\
                show_icon:false,\
                duration:24,\
                amplifier:2,\
            }]\
        }],\
    },\
] 1