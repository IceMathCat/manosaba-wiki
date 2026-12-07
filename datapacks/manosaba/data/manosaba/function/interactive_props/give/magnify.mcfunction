
item replace entity @s hotbar.8 with coal[\
    custom_name={\
         text:"放大镜",color:gold,bold:true,italic:false},\
        lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"对着可交互点长按右键进行交互；交互点附着在可交互方块附近时，按住shift即可正常使用","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一个精致的金色小放大镜，能够用它发现各种细节。","italic":false,"color":"gray"}],\
        ],\
        item_model="manosaba:magnify",\
        consumable={animation:bow,consume_seconds:1.3,has_consume_particles:false,sound:intentionally_empty},\
        custom_data={"noDrop":1b},\
        !max_stack_size\
        ]