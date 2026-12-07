execute unless score @s TalentSort matches 4 run item replace entity @s weapon.mainhand with minecraft:fermented_spider_eye[\
        item_model="manosaba:blood_crystallization",\
        item_name={"text":"诡血结晶",color:red,"italic":false,"bold":true},\
        lore=[\
        [{"text":"独特主动道具","color":"#40436b"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"最大生命值变为1，获得伤害吸收III；3分钟后最大生命值恢复到20并获得无限生命恢复III和抗性提升II","italic":false,"color":"blue"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"血族极度排斥火焰","italic":false,"color":"red",bold:true}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"封存着侯爵力量的血红结晶，鲜艳，诡秘，它的光泽令人目眩神迷，它的色彩令人驻足停留","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"“坚持下去，然后铭记这次赐福；接下来你会极其虚弱，之后坠入血池”","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"“我辈血裔受人觊觎，莫要辱没血族荣光”","italic":false,"color":"gray"}],\    
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"糟糕的体验，但为了力量......","color":"light_purple"}]\      
        ],\
         consumable={\
        has_consume_particles:false,\
        consume_seconds:1.5,\
        sound:intentionally_empty,\
        animation:"block"\
    },\
        max_stack_size=1,\
        custom_data={"blood_crystallization":1},\
        ]
execute if score @s TalentSort matches 4 run item replace entity @s weapon.mainhand with minecraft:fermented_spider_eye[\
        item_model="manosaba:blood_crystallization",\
        item_name={"text":"诡血结晶",color:red,"italic":false,"bold":true},\
        lore=[\
        [{"text":"主动天赋道具","color":"#40436b"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"最大生命值变为1，获得伤害吸收VII；6分钟后最大生命值恢复到20并获得无限生命恢复III和抗性提升II","italic":false,"color":"blue"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"血族极度排斥火焰","italic":false,"color":"red",bold:true}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"封存着侯爵力量的血红结晶，鲜艳，诡秘，它的光泽令人目眩神迷，它的色彩令人驻足停留","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"“坚持下去，然后铭记这次赐福；接下来你会极其虚弱，给孤挺过去”","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"“我辈血裔受人觊觎，万恶的偏见害我族堕入深渊，莫要辱没血族荣光”","italic":false,"color":"gray"}],\    
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"糟糕的现实，但为了荣耀......","color":"light_purple"}]\      
        ],\
         consumable={\
        has_consume_particles:false,\
        consume_seconds:1.5,\
        sound:intentionally_empty,\
        animation:"block"\
    },\
        max_stack_size=1,\
        custom_data={"blood_crystallization":1},\
        ]