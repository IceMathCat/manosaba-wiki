give @s minecraft:gunpowder[\
    custom_name={\
        text:"强效止痛药",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"警告：使用该道具的最坏后果是死亡。除非你知道自己在干什么，请不要使用。","color":"red"}],\
        [{"text":"额外须知：我们并不推崇药物过量服用，此道具只作为警示用途。","color":"red"}],\
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"获得30s抗性提升I，意志力略微上升；短期内大量服用会上瘾","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"上瘾期间意志力会巨幅提升，上瘾期结束后会更巨幅下降；上瘾时使用止痛药每次会降低1点最大生命上限","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"上面的标签和使用说明都模糊了，按照常识来讲，这玩意应该不能在短时间过量服用吧...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"其实是阿片类药物...","color":"light_purple"}]\
        ],\
    use_cooldown={seconds:10,cooldown_group:"manosaba:painkiller"},\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:1,\
    sound:intentionally_empty,\
    },\
    item_model="manosaba:painkiller",\
    max_stack_size=4,\
    custom_data={painkiller:1b},\
] 1



#manosaba:painkiller