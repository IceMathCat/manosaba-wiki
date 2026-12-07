give @s minecraft:copper_sword[\
    item_model="manosaba:steel",\
    item_name="weapon",\
    custom_name={\
        "text":"螺纹钢",\
        "color":"dark_purple",\
        "bold":true,"italic":false\
    },\
    lore=[\
        [{"text":"钝拙近战","color":"#40436b"}],\
        ["",{"text":"8.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"0.9","bold":true,"italic":false,"color":"red"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        ["",{"text":"-3% ","bold":true,"italic":false,"color":"red"},{"atlas":"minecraft:gui","sprite":"mob_effect/speed","italic":false,"color":"white"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"仔细想想,普通魔女随便融入社会的话也会被压榨吧（","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"古代魔法、现代配方,这就叫“古为今用”","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"在古代的庄园拥有一根螺纹钢究竟有多爽（）","color":"light_purple"}]\        
        ],\
    tooltip_display={hidden_components:[attribute_modifiers]},\
    max_damage=6,\
    damage=0,\
    weapon={item_damage_per_attack:1},\
    attribute_modifiers=[\
         {\
            "amount":7,\
            "type":"minecraft:attack_damage",\
            "slot":"mainhand",\
            "operation":"add_value",\
            "id":"props:rebar_damage"\
        },\
        {\
            "amount":-3.1,\
            "type":"minecraft:attack_speed",\
            "slot":"mainhand",\
            "operation":"add_value",\
            "id":"props:rebar_speed"\
        },\
        {\
            "amount":-0.003,\
            "type":"minecraft:movement_speed",\
            "slot":"mainhand",\
            "operation":"add_value",\
            "id":"props:rebar_move"\
        }\
    ],\
    max_stack_size=1,\
    enchantment_glint_override=true,\
    custom_data={blunt:1b},\
    ] 1
