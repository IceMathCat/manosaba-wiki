clear @s oxidized_copper_door[item_model="manosaba:decorated_umbrella"]

$function props_tiroaw:dead_test/undead/mark {\
    "num":$(num),\
    "item_model":"manosaba:decorated_umbrella",\
    "death_effects":[\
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
                    amplifier: 3, \
                    duration: 100, \
                    id: "minecraft:absorption", \
                    show_icon: true,\
                    show_particles: false\
                },\
            ],\
        }\
    ]\
}

return fail