scoreboard players remove @s TarotLife 1
scoreboard players set @s deadtest 0

$function props_tiroaw:dead_test/undead/mark {\
    "num":$(num),\
    "item_model":"manosaba:tarot_7",\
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
                    id: "minecraft:regeneration", \
                    show_icon: true,\
                },\
                {\
                    amplifier: 1, \
                    duration: 100, \
                    id: "minecraft:absorption", \
                    show_icon: true,\
                },\
            ],\
        }\
    ]\
}
#function manosaba:game/teleport/prison_tele_self
return fail
