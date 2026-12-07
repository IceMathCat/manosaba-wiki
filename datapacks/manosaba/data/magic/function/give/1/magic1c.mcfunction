
item replace entity @s hotbar.7 with coal\
    [custom_name=\
        [\
            {text:"❆",color:white,bold:false,italic:false},\
            {text:"凝淞",color:aqua,bold:true,italic:false},\
            {text:"❆",color:white,bold:false,italic:false}\
        ],\
    lore=[\
        [{"text":"解放术","color":"#dc2020"}],\
        [{"text":"120.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"},\
        "    ",{"text":"50.0","bold":true,"italic":false,"color":"white"},{"text":" 🔮","italic":false,"bold":false,"color":"#d573ff"},],\
        [{"text":"魔法效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"立刻对周围(7m)的所有人释放一次寒气冲击，增加目标 50 寒冷值","italic":false,"color":"#ffcce6"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"命中目标的寒冷值","italic":false,"color":"gray"},{"text":"超出100","italic":false,"color":"red"},{"text":"则会进入","italic":false,"color":"gray"},{"text":"冻结状态","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"存在目标被冻结时会获得一次性冰锤","italic":false,"color":"green"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"冰锤攻击冻结目标能额外造成","italic":false,"color":"gray"},{"text":"40%已损生命","italic":false,"color":"red"},{"text":"的附加伤害(不穿透护甲)","italic":false,"color":"gray"}],\
        "",\
        ["",{"text":">  ","italic":false,"color":"yellow",bold:true},{"text":"丢出以 ","italic":false,"color":"gray",bold:false},{"text":"切换 ","italic":false,"color":"white",bold:false},{"text":"联携术","italic":false,"color":"#c66aff",bold:false},{"text":"  <","italic":false,"color":"yellow",bold:true}],\
        ],\
    item_model="magic:magic_1c",\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:0,\
    sound:intentionally_empty,\
    },\
    max_stack_size=1,\
    custom_data={"noDrop":1b},\
    item_name="magic_c",\
] 1