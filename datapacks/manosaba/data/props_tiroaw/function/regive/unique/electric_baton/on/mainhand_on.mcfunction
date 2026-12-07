say 1
execute as @s at @s run playsound minecraft:ui.button.click ambient @a ~ ~ ~ 0.5
$item replace entity @s weapon.mainhand with minecraft:oxidized_copper_bulb[\
    item_model="manosaba:electric_baton",\
    item_name="unique",\
    custom_name={\
        text:"电棍（开）",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"独特主动钝拙近战","color":"#40436b"}],\
        ["",{"text":"4.0","bold":true,"italic":false,"color":"white"},{"text":" 🗡","color":"#ff2e2e","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"4.0","bold":true,"italic":false,"color":"green"},{"text":" ⌚","italic":false,"color":"#ffd438"},{"text":" | ","italic":false,"color":"gray"},{"text":"3.0","bold":true,"italic":false,"color":"white"},{"text":" 📏","bold":true,"italic":false,"color":"#90ecfe"}],\
        [{"text":"1.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\       
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"关闭电源；激活状态下攻击会消耗电量，伤害提升且造成电击伤害","italic":false,"color":"blue"}],\
        ["",{"text":"⊱  ","italic":false,"color":"gray"},{"text":"[触电]：暂时失能,并进入一段时间的严重虚弱状态","italic":false,"color":"dark_gray"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一秒六棍不是我的极限，而是电池的极限","italic":false,"color":"gray"}],\
        ],\
    attribute_modifiers=[\
        {\
            amount:3,\
            type:"minecraft:attack_damage",\
            slot:"mainhand",\
            operation:"add_value",\
            id:"props:base_attack_damage"\
        },\
    ],\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:{sound_id:""}\
    },\
    use_cooldown={seconds:1,cooldown_group:energy_props},\
    max_stack_size=1,\
    max_damage=6,\
    damage=$(damage),\
    custom_data={\
        additional_damage:2\
    },\
] 1 
