give @s minecraft:magma_cream[\
    item_model="minecraft:splash_potion",\
    custom_name={\
        text:"瓶封阳燧",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"丢出一个火焰瓶，每秒对被击中的玩家造成1点火焰伤害，持续6秒；也会烧毁附近的掉落物","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[灼伤]：每次受伤都会额外附加伤害","italic":false,"color":"dark_gray"}],\
        [{"text":"可合成：","bold":true,"italic":false,"color":"yellow"}],\
        ["",{"text":"⊱  ","italic":false,"color":"green"},{"text":"螺纹钢(1/4)","italic":false,"color":"dark_green"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"看起来是前辈用瓶子灌装的火焰魔法，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"里面的家伙可不老实，防护手段很重要哦！","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"「阳燧」是古时的火哦","color":"light_purple"}]\    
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
    custom_data={bottled_fire:1},\
    potion_contents={custom_color:16750848},\
] 1