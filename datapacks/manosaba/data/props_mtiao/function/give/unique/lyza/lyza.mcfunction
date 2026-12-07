give @s minecraft:goat_horn[\
       item_model="manosaba:yourworth",\
       custom_name={\
        text:"「白笛」",\
        color:"white",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"独特主动道具","color":"#00ffbf"}],\
        [{"text":"20.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"根据持有最多种类的物品给予10秒相应效果（武器：力量I；防具：抗性提升I；均衡：速度I）","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"被人托付的，白色的哨子，触感冰凉，摸起来像是骨头做的。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"有种非常奇怪的感觉，带在身上总觉得能听到其中的低语，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"光是拿在手里，沉甸甸的手感就能感觉到其意义非凡。","italic":false,"color":"gray"}],\    
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"拿着它在各种超自然的事物附近，就能隐隐感觉到它们之间的独特共鸣，","italic":false,"color":"gray"}],\            
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"倘若吹响的话..........","italic":false,"color":"gray"}]\           
        ],\
    tooltip_display={hidden_components:[instrument]},\
         use_cooldown={seconds:20,cooldown_group:"manosaba:lysa"},\
         max_stack_size=1,\
         max_damage=3,\
         damage=0,\
         instrument={\
              range:16,\
              use_duration:0.05,\
              description:"",\
              sound_event:{sound_id:"intentionally_empty",\
                           range:16}\
         },\
         custom_data={"lyza":1},\
]