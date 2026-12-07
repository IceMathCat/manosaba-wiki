$item replace entity @a[tag=detector_failed_main,scores={ready=1,dead=0}] weapon.mainhand with minecraft:ghast_tear[\
    custom_name={\
        text:"探测仪",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"对着近处的玩家使用，可以检测出其背包的空槽位数","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一把外形酷似金属探测仪的仪器，","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"貌似能够探测出他人背包的空槽位数...","italic":false,"color":"gray"}]\
        ],\
    consumable={consume_seconds:1.6,has_consume_particles:false,sound:intentionally_empty,animation:bow},\
    item_model="manosaba:detector",\
    !max_stack_size,\
    max_damage=8,\
    damage=$(failed_damage),\
    custom_data={detector:1b},\
    use_cooldown={cooldown_group:"manosaba:detector",seconds:2},\
] 1

tag @a remove detector_failed_main