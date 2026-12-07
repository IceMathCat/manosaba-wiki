item replace entity @a[tag=dynamic_auxiliary_device] weapon.mainhand with minecraft:gunpowder[\
    custom_name={\
        text:"动能辅助装置",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"20.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"手持时摔落阈值升高；使用后向前冲刺一段距离","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"似乎是前辈制作的魔法背包，可以从侧面喷气。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"即使不激活它它也会帮你喷气抵消摔落的冲击。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"冷知识：威龙是龙，龙会飞很正常。","color":"light_purple"}]\
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\    
    attribute_modifiers=[{type:safe_fall_distance,amount:4,slot:mainhand,operation:add_value,id:"1780751388317"},{type:safe_fall_distance,amount:4,slot:offhand,operation:add_value,id:"1780751388318"}],\
    use_cooldown={seconds:20,cooldown_group:"manosaba:dynamic_auxiliary_device"},\
    item_model="manosaba:dynamic_auxiliary_device",\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:0,\
    sound:intentionally_empty,\
    },\
    max_stack_size=1,\
    custom_data={dynamic_auxiliary_device:1b},\
] 1
tag @a[tag=dynamic_auxiliary_device] remove dynamic_auxiliary_device 