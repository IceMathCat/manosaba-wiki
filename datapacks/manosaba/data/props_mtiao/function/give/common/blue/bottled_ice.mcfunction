give @s minecraft:prismarine_shard[\
    item_model="minecraft:splash_potion",\
    custom_name={\
        text:"瓶封寒酥",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"丢出一个寒冰瓶，对被击中的玩家造成4点冰冻伤害并让其无法移动，持续3秒","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[冻伤]：攻击速度降低","italic":false,"color":"dark_gray"}],\
        [{"text":"可合成：","bold":true,"italic":false,"color":"yellow"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"螺纹钢(1/4)","italic":false,"color":"dark_green"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"看起来是前辈用瓶子灌装的冰霜魔法，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"里面的家伙可不温顺，做好瞄准很重要哦！","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"「寒酥」是古时的雪哦","color":"light_purple"}]\    
        ],\
    tooltip_display={hidden_components:[potion_contents]},\
    consumable={\
        animation:brush,\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:intentionally_empty,\
    },\
    max_stack_size=1,\
    enchantment_glint_override=true,\
    custom_data={bottled_ice:1},\
    potion_contents={custom_color:13101055},\
] 1