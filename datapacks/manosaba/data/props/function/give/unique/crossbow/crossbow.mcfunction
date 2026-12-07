give @s minecraft:crossbow[\
    item_model="minecraft:crossbow",\
    custom_name={\
        text:"弩枪",\
        color:gold,\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"远程","color":"#1ad1ff"}],\
        ["",{"text":"13.0","bold":true,"italic":false,"color":"white"},{"text":" 🏹","italic":false,"color":"green"},{"text":" | ","italic":false,"color":"gray"},{"text":"5.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"会客厅墙上悬挂的弩，保存完好，击发功能正常。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"英文名叫crossbow，所以又叫十字弓。","italic":false,"color":"gray"}]\
        ],\
    tooltip_display={hidden_components:[charged_projectiles]},\
    max_damage=5,\
    max_stack_size=1,\
    use_cooldown={\
        seconds:5\
    },\
    item_name="weapon",\
]