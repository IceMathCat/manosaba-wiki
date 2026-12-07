
data remove storage weapon:data save
data modify storage weapon:data save.chisel set value {components: {"!minecraft:max_stack_size": {}, "minecraft:attribute_modifiers": [{amount: 2.0d, id: "manosaba:chisel", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}, {amount: -1.5d, id: "manosaba:chisel", operation: "add_value", slot: "mainhand", type: "minecraft:attack_speed"}, {amount: -1.5d, id: "manosaba:chisel", operation: "add_value", slot: "mainhand", type: "minecraft:entity_interaction_range"}], "minecraft:custom_data": {sharp: 1b}, "minecraft:custom_name": {bold: 1b, color: "green", italic: 0b, text: "凿刻刀"}, "minecraft:damage": 0, "minecraft:item_model": "manosaba:chisel", "minecraft:item_name": "weapon", "minecraft:lore": [{color: "#FF301A", text: "锐利近战"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "3.0"}, {color: "#FF2E2E", italic: 0b, text: " 🗡"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "green", italic: 0b, text: "2.5"}, {color: "#FFD438", italic: 0b, text: " ⌚"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "red", italic: 0b, text: "1.5"}, {bold: 1b, color: "#90ECFE", italic: 0b, text: " 📏"}], text: ""}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "画室中用于石膏雕塑的凿刻刀，前端锋利。"}], text: ""}], "minecraft:max_damage": 6, "minecraft:tooltip_display": {hidden_components: ["minecraft:attribute_modifiers"]}, "minecraft:weapon": {}}, count: 1, id: "minecraft:feather"}

function manosaba:weapon/main/summon/chisel/chisel1 with storage weapon:data save
function manosaba:weapon/main/summon/chisel/chisel2 with storage weapon:data save
function manosaba:weapon/main/summon/chisel/chisel3 with storage weapon:data save
function manosaba:weapon/main/summon/chisel/chisel4 with storage weapon:data save
function manosaba:weapon/main/summon/chisel/chisel5 with storage weapon:data save
function manosaba:weapon/main/summon/chisel/chisel6 with storage weapon:data save
function manosaba:weapon/main/summon/chisel/chisel7 with storage weapon:data save
function manosaba:weapon/main/summon/chisel/chisel8 with storage weapon:data save
function manosaba:weapon/main/summon/chisel/chisel9 with storage weapon:data save
function manosaba:weapon/main/summon/chisel/chisel10 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=chisel] add weaponCost2