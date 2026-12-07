advancement revoke @s only props_tiroaw:place_monitor
clear @s minecraft:waxed_exposed_copper 1
summon minecraft:item_display ~ ~ ~ {\
    billboard: "vertical", \
    item_display: "head", \
    transformation: {\
        left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [1.5f, 1.5f, 1.5f], \
        translation: [0.0f, -0.5f, 0.0f]\
    },\
    item: {\
        components: {\
            "minecraft:attribute_modifiers": [\
                {amount: 2.0d, id: "props:base_attack_damage", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}, \
                {amount: 2.0d, id: "props:base_attack_damage", operation: "add_value", slot: "offhand", type: "minecraft:attack_damage"}\
            ], \
            "minecraft:consumable": {\
                animation: "block", \
                consume_seconds: 1.0f, \
                has_consume_particles: 0b, \
                sound: {range: 0.0f, sound_id: "minecraft:block.amethyst_block.hit"}\
            }, \
            "minecraft:custom_data": {monitor: 1}, \
            "minecraft:custom_name": {bold: 1b, color: "gold", italic: 0b, text: "典狱长雕像"}, \
            "minecraft:damage_resistant": {types: "#minecraft:is_fire"}, \
            "minecraft:item_model": "manosaba:wooden_prison_warden", \
            "minecraft:lore": [\
                {text:""}, \
                {text:"被血液激活的雕像，放置后可以变为定点监控", bold: 0b, color: "white", italic: 1b}, \
                {text:""}, \
                {text:"好矮", bold: 0b, color: "gray", italic: 1b}, \
                {text:"weapon/magical props", bold: 1b, color: "red", italic: 1b}\
            ], \
            "minecraft:max_stack_size": 1,\
        }, \
        count: 1, \
        id: "minecraft:waxed_exposed_copper"\
    },\
    Tags: ["uninitialized","monitor"],\
}
scoreboard players operation @n[tag=uninitialized,tag=monitor] num = @s num
tag @n[tag=uninitialized,tag=monitor] remove uninitialized
clear @s minecraft:open_eyeblossom
function props_tiroaw:give/unique/prison_warden/eye_of_peison_warden