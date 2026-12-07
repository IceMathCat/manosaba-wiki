
item replace entity @s hotbar.7 with coal\
    [custom_name=\
        [\
            {text:"❆",color:white,bold:false,italic:false},\
            {text:"霜破",color:aqua,bold:true,italic:false},\
            {text:"❆",color:white,bold:false,italic:false}\
        ],\
    lore=[\
        [{"text":"联携术","color":"#c66aff"}],\
        [{"text":"45.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"},\
        "    ",{"text":"30.0","bold":true,"italic":false,"color":"white"},{"text":" 🔮","italic":false,"bold":false,"color":"#d573ff"},],\
        [{"text":"魔法效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"以5m内的冰花为圆心半径5m，引爆(清空)其中所有人的寒气值造成一次无伤害的爆炸","italic":false,"color":"#ffcce6"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"引爆范围内的寒气值总量越多爆炸动量越大","italic":false,"color":"white"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"对除了自己以外的人造成一定时间的眩晕","italic":false,"color":"red"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"在爆炸的位置会留下调查阶段可见的爆破痕迹","italic":false,"color":"gray"}],\
        "",\
        ["",{"text":">  ","italic":false,"color":"yellow",bold:true},{"text":"丢出以 ","italic":false,"color":"gray",bold:false},{"text":"切换/解锁 ","italic":false,"color":"white",bold:false},{"text":"解放术","italic":false,"color":"#dc2020",bold:false},{"text":"  <","italic":false,"color":"yellow",bold:true}],\
        ],\
    item_model="magic:magic_1b",\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:0,\
    sound:intentionally_empty,\
    },\
    max_stack_size=1,\
    custom_data={"noDrop":1b},\
    item_name="magic_b",\
] 1