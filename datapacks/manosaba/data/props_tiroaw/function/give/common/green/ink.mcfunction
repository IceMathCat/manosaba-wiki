give @s minecraft:splash_potion[\
    custom_name={\
        text:"墨水瓶",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"丢出一个墨水瓶，使附近玩家获得4.5秒失明和缓慢I","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"玻璃制成的墨水瓶，其中还有大半瓶墨水。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"可怜的墨鱼...","color":"light_purple"}]\
        ],\
    max_stack_size=4,\
    tooltip_display={hidden_components:[potion_contents]},\
    potion_contents={\
        custom_color:1,\
        custom_effects:[\
            {\
            id:blindness,\
            show_particles:false,\
            show_icon:false,\
            duration:100,\
            amplifier:0,\
            },\
            {\
            id:slowness,\
            show_particles:false,\
            show_icon:false,\
            duration:90,\
            amplifier:0,\
            },\
        ],\
    }\
] 1