give @s minecraft:respawn_anchor[\
    item_model="manosaba:anchor",\
    custom_name={\
        text:"传送锚",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"独特主动道具","color":"#00ffbf"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"生成一个所有人可见的锚点，再次使用可以传送到其上方","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"满能量的传送锚，可以支持一次单人传送。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"再也不怕早八迟到了！","color":"light_purple"}]\
        ],\
    consumable={\
        animation:"bow",\
        has_consume_particles:false,\
        consume_seconds:2,\
        sound:{\
            sound_id:"",\
            range:0,\
        }\
    },\
    use_cooldown={seconds:2s,cooldown_group:anchor},\
    damage_resistant={types:"#is_fire"},\
    max_stack_size=1,\
    custom_data={\
        bind:0\
    },\
    block_state={charge:"1"},\
] 1