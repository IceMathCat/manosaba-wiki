
data remove storage weapon:data save
data modify storage weapon:data save.brick set value {components: {"!minecraft:max_stack_size": {}, "minecraft:attribute_modifiers": [{amount: 4.5d, id: "manosaba:carbonized_brick", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}, {amount: -3.3d, id: "manosaba:carbonized_brick", operation: "add_value", slot: "mainhand", type: "minecraft:attack_speed"}, {amount: -0.013d, id: "manosaba:carbonized_brick", operation: "add_value", slot: "mainhand", type: "minecraft:movement_speed"}], "minecraft:custom_data": {blunt: 1b}, "minecraft:custom_name": {bold: 1b, color: "blue", italic: 0b, text: "覆碳石砖"}, "minecraft:damage": 0, "minecraft:item_model": "manosaba:brick", "minecraft:item_name": "weapon", "minecraft:lore": [{color: "#40436B", text: "钝拙近战"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "5.5"}, {color: "#FF2E2E", italic: 0b, text: " 🗡"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "red", italic: 0b, text: "0.7"}, {color: "#FFD438", italic: 0b, text: " ⌚"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "3.0"}, {bold: 1b, color: "#90ECFE", italic: 0b, text: " 📏"}], text: ""}, {extra: [{bold: 1b, color: "red", italic: 0b, text: "-13% "}, {atlas: "minecraft:gui", color: "white", italic: 0b, sprite: "minecraft:mob_effect/speed"}], text: ""}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "表面裹了一层黑乎乎的碳粉，似乎是哪里的炉砖。"}], text: ""}], "minecraft:max_damage": 7, "minecraft:tooltip_display": {hidden_components: ["minecraft:attribute_modifiers"]}, "minecraft:weapon": {disable_blocking_for_seconds: 2.0f}}, count: 1, id: "minecraft:feather"}
function manosaba:weapon/main/summon/brick/brick1 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick2 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick3 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick4 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick5 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick6 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick7 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick8 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick9 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick10 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick11 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick12 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick13 with storage weapon:data save
function manosaba:weapon/main/summon/brick/brick14 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=brick] add weaponCost3