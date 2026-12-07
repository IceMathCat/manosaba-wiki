$give @s minecraft:respawn_anchor[\
    item_model="manosaba:anchor",\
    custom_name={\
        text:"传送锚",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"独特主动道具","color":"#00ffbf"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"传送至对应的锚点","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"已绑定传送点的传送锚，可以支持一次单人传送。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"序列号:$(num)","italic":false,"color":"gray"}]\
        ],\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:0.1,\
        sound:{\
            sound_id:"minecraft:block.amethyst_block.hit",\
            range:4,\
        }\
    },\
    use_cooldown={seconds:2s,cooldown_group:anchor},\
    damage_resistant={types:"#is_fire"},\
    max_stack_size=1,\
    max_damage=$(num),\
    custom_data={\
        bind:1\
    },\
    enchantments={\
        binding_curse:1\
    },\
] 1
