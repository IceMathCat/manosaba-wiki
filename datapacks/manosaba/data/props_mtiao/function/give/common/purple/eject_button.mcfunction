give @s minecraft:resin_brick[\
    item_model="manosaba:exile_button",\
    custom_name={\
        text:"逃脱按键",color:"dark_purple",bold:true,italic:false},\
lore=[\
        [{"text":"被动道具","color":"#00ffbf"}],\
        [{"text":"被动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"手持时受伤后会传送进入惩罚室并在下一个任务结束后释放，可以抵挡一次致命伤害","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"奇特材质制成的红色按钮，握在手里时能清楚地感知到自己正在被神秘力量庇护着。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"或许面对死神都能逃脱......","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"<我会出手救你的，但你的意志无关紧要；受伤，转移，支付代价，除非死神亲自要人，不然你只能服从，呵呵>","color":"light_purple"}]\
        ],\
    max_stack_size=1,\
    death_protection={\
    death_effects:[{type:apply_effects,effects:[{id:"minecraft:resistance",amplifier:5,duration:60}]}]\
    },\
    custom_data={"eject_button":1},\
] 1