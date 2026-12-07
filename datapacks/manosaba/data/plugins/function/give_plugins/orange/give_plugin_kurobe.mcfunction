give @s minecraft:popped_chorus_fruit[\
    item_model="plugin:kurobe",\
    custom_name={\
        text:"看守的遗落物",\
        color:"#FFD085",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"遗物","color":"#400053"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"这只是一个口袋。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"它的主人已经不记得自己是谁了，","italic":false,"color":"gray"}],\  
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"不记得自己的名字，不记得自己曾经喜欢什么、害怕什么、珍视什么。","italic":false,"color":"gray"}],\          
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"但是——有一样东西，她的身体还记得。那就是“要把重要的东西收好”。","italic":false,"color":"gray"}],\          
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"………………","italic":false,"color":"#BECAD1"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"（这个口袋可以打开。里面装着什么，后果自负。）","italic":false,"color":"#BECAD1"}],\  
        ],\
    max_stack_size=1,\
    custom_data={plugin:orange},\
    consumable={\
        animation:block,\
        has_consume_particles:false,\
        sound:"minecraft:item.lead.untied"\
    },\
    item_name="unique"\
]