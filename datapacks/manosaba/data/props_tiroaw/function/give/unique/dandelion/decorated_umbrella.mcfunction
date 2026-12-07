give @p minecraft:oxidized_copper_door[\
    item_model="manosaba:decorated_umbrella",\
    custom_name={\
        text:"雨伞",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        {text:""},\
        {text:"一把造型奇特的雨伞，伞尾系上了蒲公英的茎秆",color:white,bold:false,italic:true},\
        "",\
        {text:"拿着它总有一种莫名的安心",color:gray,bold:false,italic:true},\
        {text:"magic props",color:"red",bold:true,italic:true}\
    ],\
    consumable={\
        animation:"block",\
        has_consume_particles:false,\
        consume_seconds:32767,\
        sound:{\
            sound_id:"",\
            range:0,\
        }\
    },\
    death_protection={\
        death_effects: [\
            {\
                type: "minecraft:clear_all_effects"\
            },\
            {\
                type: "minecraft:apply_effects", \
                effects: [\
                    {\
                        amplifier: 1, \
                        duration: 200, \
                        id: "minecraft:invisibility", \
                        show_icon: true,\
                        show_particles: false\
                    }, \
                    {\
                        amplifier: 0, \
                        duration: 200, \
                        id: "minecraft:regeneration", \
                        show_icon: true,\
                        show_particles: false\
                    },\
                    {\
                        amplifier: 1, \
                        duration: 100, \
                        id: "minecraft:absorption", \
                        show_icon: true,\
                        show_particles: false\
                    },\
                ],\
            }\
        ]\
    },\
    max_stack_size=1,\
    max_damage=2,\
    damage=0,\
    custom_data={\
        umbrella:1\
    }\
] 1