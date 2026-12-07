item replace entity @a[tag=nnk_rifle] weapon.mainhand with minecraft:gold_ingot[\
    item_model="manosaba:nnk_rifle",\
    custom_data={nnk_rifle:1b},\
    custom_name={text:"魔法步枪",color:"gold",bold:true,italic:false},\
    lore=[\
        [{"text":"天赋主动远程","color":"#1ad1ff"}],\
        ["",{"text":"4.0","bold":true,"italic":false,"color":"white"},{"text":" 🏹","italic":false,"color":"green"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"}],\
         [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"子弹会额外造成当前压力值*0.1的伤害","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"压力值越低，子弹散射越大；备弹为6发，每天会补充1发","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"站定不动射击散射减半，蹲下不动射击散射再减半","italic":false,"color":"blue"}],\
        "",\       
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"我一定...会为你复仇的","italic":false,"color":"gray"}],\
        ["",{"text":"    ","italic":false,"color":"yellow"},{"text":"...","italic":false,"color":"gray"}]\
        ],\
        consumable={animation:bow,consume_seconds:0,has_consume_particles:false,sound:intentionally_empty},\
        max_stack_size=1,\
        use_cooldown={cooldown_group:"manosaba:nnk_rifle",seconds:1.0}\
        ]

tag @a remove nnk_rifle