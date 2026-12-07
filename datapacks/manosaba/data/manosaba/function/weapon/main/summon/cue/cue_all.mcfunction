
data remove storage weapon:data save
data modify storage weapon:data save.cue set value {components: {"minecraft:attribute_modifiers": [{amount: 3.0d, id: "props:base_attack_speed", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}, {amount: -2.4d, id: "props:base_attack_speed", operation: "add_value", slot: "mainhand", type: "minecraft:attack_speed"}, {amount: 1.0d, id: "props:base_attack_range", operation: "add_value", slot: "mainhand", type: "minecraft:entity_interaction_range"}], "minecraft:custom_data": {blunt: 1b}, "minecraft:custom_name": {bold: 1b, color: "blue", italic: 0b, text: "台球杆"}, "minecraft:damage": 0, "minecraft:item_model": "manosaba:cue", "minecraft:item_name": "weapon", "minecraft:lore": [{color: "#40436B", text: "钝拙近战"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "4.0"}, {color: "#FF2E2E", italic: 0b, text: " 🗡"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "1.6"}, {color: "#FFD438", italic: 0b, text: " ⌚"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "4.0"}, {bold: 1b, color: "#90ECFE", italic: 0b, text: " 📏"}], text: ""}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "一根木质的台球杆。"}], text: ""}, {extra: [{color: "yellow", italic: 0b, text: "     "}, {color: "light_purple", text: "你会用它来打台球的，对吧？"}], text: ""}], "minecraft:max_damage": 7, "minecraft:max_stack_size": 1, "minecraft:tooltip_display": {hidden_components: ["minecraft:attribute_modifiers"]}, "minecraft:weapon": {}}, count: 1, id: "minecraft:breeze_rod"}

function manosaba:weapon/main/summon/cue/cue1 with storage weapon:data save
function manosaba:weapon/main/summon/cue/cue2 with storage weapon:data save
function manosaba:weapon/main/summon/cue/cue3 with storage weapon:data save
function manosaba:weapon/main/summon/cue/cue4 with storage weapon:data save
function manosaba:weapon/main/summon/cue/cue5 with storage weapon:data save
function manosaba:weapon/main/summon/cue/cue6 with storage weapon:data save
function manosaba:weapon/main/summon/cue/cue7 with storage weapon:data save
function manosaba:weapon/main/summon/cue/cue8 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=cue] add weaponCost3