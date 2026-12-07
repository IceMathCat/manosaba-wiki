scoreboard players set @s TalentSort 4

give @s feather[\
    custom_name={\
        text:"吸血鬼之牙",\
        color:"red",\
        bold:true,italic:false\
    },\
    item_model="manosaba:vampire_tooth",\
    !max_stack_size,\
    max_damage=100,\
    damage=99,\
    custom_data={sharp:1b,"vampire":1},\
    attribute_modifiers=[\
        {\
            amount:1,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        },\
        {\
            amount:-1,\
            type:"entity_interaction_range",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        },\
        {\
            amount:0,\
            type:"minecraft:attack_speed",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_speed"\
        },\
    ],\
    lore=[\
        [{"text":"主动天赋道具","color":"#1ad1ff"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"受到19点伤害，该道具将转换为诡血结晶","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"接下来请继续作为吸血鬼在魔女岛生存下去吧！","italic":false,"color":"light_purple"}],\
        ],\
        consumable={\
        has_consume_particles:false,\
        consume_seconds:1000000000,\
        sound:intentionally_empty,\
        animation:block\
    },\
        use_cooldown={seconds:120},\
] 1