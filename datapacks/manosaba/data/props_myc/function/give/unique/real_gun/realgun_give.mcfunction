#单局唯一道具
#弹药数为RGammo(data)
give @s minecraft:iron_ingot[\
    item_name="weapon",\
    item_model="manosaba:revolver",\
    custom_name={text:"真正的手枪",color:gold,bold:true,italic:false},\
    lore=[\
        [{"text":"独特远程","color":"#1ad1ff"}],\
        ["",{"text":"16.0","bold":true,"italic":false,"color":"white"},{"text":" 🏹","italic":false,"color":"green"},{"text":" | ","italic":false,"color":"gray"},{"text":"0.5s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一把很有分量的手枪,击发功能正常。","italic":false,"color":"gray"}]\
        ],\
        consumable={animation:bow,consume_seconds:0,has_consume_particles:false,sound:intentionally_empty},\
        max_damage=6,\
        damage=3,\
        max_stack_size=1,\
        use_cooldown={cooldown_group:"manosaba:revolver",seconds:0.5}\
        ]