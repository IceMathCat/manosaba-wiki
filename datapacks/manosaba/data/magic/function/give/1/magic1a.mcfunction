
item replace entity @s hotbar.6 with coal\
    [custom_name=\
        [\
            {text:"❆",color:white,bold:false,italic:false},\
            {text:"雪莲",color:aqua,bold:true,italic:false},\
            {text:"❆",color:white,bold:false,italic:false}\
        ],\
    lore=[\
        [{"text":"通常术","color":"gold"}],\
        [{"text":"12.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"},\
        "    ",{"text":"20.0","bold":true,"italic":false,"color":"white"},{"text":" 🔮","italic":false,"bold":false,"color":"#d573ff"},],\
        [{"text":"魔法效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"在指针位置种下一朵冰花，冰花生成时附近(5m)的玩家会被减速并增加 20 寒冷值","italic":false,"color":"#ffcce6"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"冰花享受固有被动效果，且可与本体被动叠加","italic":false,"color":"white"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"冰花存在6s，融化后留下调查阶段可见的水痕","italic":false,"color":"gray"}],\
        "",\
        {"text":"固有被动：","bold":true,"italic":false,"color":"#ffa557"},{"text":"『高冷』","bold":true,"italic":false,"color":"#90efff"},\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"织雪周围(2m)的人会被不断叠加寒冷值(最高100，每秒叠加5层)","italic":false,"color":"white"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"寒冷值越高，机动性影响越大","italic":false,"color":"red"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"寒冷值大于50的目标身上会附着明显的冰雪粒子","italic":false,"color":"yellow"}],\
        ],\
    item_model="magic:magic_1a",\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:0,\
    sound:intentionally_empty,\
    },\
    max_stack_size=1,\
    custom_data={"noDrop":1b},\
    item_name="magic_a",\
] 1