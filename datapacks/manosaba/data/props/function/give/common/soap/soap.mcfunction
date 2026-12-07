give @s minecraft:lingering_potion[\
    item_model="manosaba:soap",\
    custom_name={\
        text:"肥皂",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"丢出一个肥皂创造一个区域，在其中可以获得22秒速度II","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"就是普通的肥皂。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"小心地滑","color":"light_purple"}]\    
        ],\
    tooltip_display={hidden_components:[potion_contents]},\    
    max_stack_size=1,\
    potion_contents={\
        potion:"minecraft:strong_swiftness"\
    }\
]