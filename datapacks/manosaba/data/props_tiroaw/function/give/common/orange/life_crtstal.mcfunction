give @s minecraft:end_crystal[\
    custom_name={\
        text:"生命水晶",\
        color:"gold",\
        bold:true,italic:false\
    },\
lore=[\
        [{"text":"被动道具","color":"#00ffbf"}],\
        [{"text":"被动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"放在副手后可以抵消致命伤害并获得15秒虚弱II和速度III、10秒生命恢复I。","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"晶莹剔透的水晶,似乎散发着淡淡的光辉。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"可以在关键时刻救你一命","color":"light_purple"}]\
        ],\
    max_stack_size=1,\
    death_protection={\
        death_effects: [\
            {\
                type: "minecraft:clear_all_effects"\
            }, \
            {\
                type: "minecraft:apply_effects", \
                effects: [\
                    {\
                       amplifier: 1b, \
                        duration: 300, \
                        id: "minecraft:weakness", \
                        show_icon: 1b\
                    }, \
                    {\
                        amplifier: 2b, \
                        duration: 300, \
                        id: "minecraft:speed", \
                        show_icon: 1b\
                    }, \
                    {\
                        amplifier: 0b, \
                        duration: 200, \
                        id: "minecraft:regeneration", \
                        show_icon: 1b\
                    }\
                ],\
            }\
        ]\
    },\
] 1

