
data remove storage weapon:data save
data modify storage weapon:data save.baton set value {components: {"minecraft:attribute_modifiers": [{amount: 3.0d, id: "props:base_attack_damage", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}], "minecraft:consumable": {animation: "none", consume_seconds: 0.0f, has_consume_particles: 0b, sound: {sound_id: "minecraft:"}}, "minecraft:custom_data": {additional_damage: 2}, "minecraft:custom_name": {bold: 1b, color: "gold", italic: 0b, text: "电棍（开）"}, "minecraft:damage": 0, "minecraft:item_model": "manosaba:electric_baton", "minecraft:item_name": "unique", "minecraft:lore": [{color: "#40436B", text: "独特主动钝拙近战"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "4.0"}, {color: "#FF2E2E", italic: 0b, text: " 🗡"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "green", italic: 0b, text: "4.0"}, {color: "#FFD438", italic: 0b, text: " ⌚"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "3.0"}, {bold: 1b, color: "#90ECFE", italic: 0b, text: " 📏"}], text: ""}, {bold: 1b, color: "white", extra: [{bold: 0b, color: "#FFD438", italic: 0b, text: " ⌚"}], italic: 0b, text: "1.0s"}, {bold: 1b, color: "aqua", italic: 0b, text: "主动效果："}, {extra: [{color: "dark_aqua", italic: 0b, text: "⊱  "}, {color: "blue", italic: 0b, text: "关闭电源；激活状态下攻击会消耗电量，伤害提升且造成电击伤害"}], text: ""}, {extra: [{color: "gray", italic: 0b, text: "⊱  "}, {color: "dark_gray", italic: 0b, text: "[触电]：暂时失能,并进入一段时间的严重虚弱状态"}], text: ""}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "一秒六棍不是我的极限，而是电池的极限"}], text: ""}], "minecraft:max_damage": 6, "minecraft:max_stack_size": 1, "minecraft:tooltip_display": {hidden_components: ["minecraft:attribute_modifiers"]}, "minecraft:use_cooldown": {cooldown_group: "minecraft:energy_props", seconds: 1.0f}}, count: 1, id: "minecraft:oxidized_copper_bulb"}
function manosaba:weapon/main/summon/baton/baton1 with storage weapon:data save
function manosaba:weapon/main/summon/baton/baton2 with storage weapon:data save
function manosaba:weapon/main/summon/baton/baton3 with storage weapon:data save
function manosaba:weapon/main/summon/baton/baton4 with storage weapon:data save
function manosaba:weapon/main/summon/baton/baton5 with storage weapon:data save
function manosaba:weapon/main/summon/baton/baton6 with storage weapon:data save
function manosaba:weapon/main/summon/baton/baton7 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=baton] add weaponCost5



