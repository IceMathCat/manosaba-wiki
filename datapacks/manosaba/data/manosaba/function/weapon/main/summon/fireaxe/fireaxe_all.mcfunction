
data remove storage weapon:data save
data modify storage weapon:data save.fireaxe set value {components: {"!minecraft:max_stack_size": {}, "minecraft:attribute_modifiers": [{amount: 5.0d, id: "manosaba:fireaxe", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}, {amount: -3.3d, id: "manosaba:fireaxe", operation: "add_value", slot: "mainhand", type: "minecraft:attack_speed"}, {amount: -0.015d, id: "manosaba:fireaxe", operation: "add_value", slot: "mainhand", type: "minecraft:movement_speed"}], "minecraft:custom_data": {sharp: 1b}, "minecraft:custom_name": {bold: 1b, color: "dark_purple", italic: 0b, text: "消防斧"}, "minecraft:damage": 0, "minecraft:item_model": "manosaba:fireaxe", "minecraft:item_name": "weapon", "minecraft:lore": [{color: "#FF301A", text: "锐利近战"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "6.0"}, {color: "#FF2E2E", italic: 0b, text: " 🗡"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "red", italic: 0b, text: "0.7"}, {color: "#FFD438", italic: 0b, text: " ⌚"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "3.0"}, {bold: 1b, color: "#90ECFE", italic: 0b, text: " 📏"}], text: ""}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "有着厚重红漆的斧身，貌似被看守用于修剪作业..."}], text: ""}], "minecraft:max_damage": 10, "minecraft:tooltip_display": {hidden_components: ["minecraft:attribute_modifiers"]}, "minecraft:weapon": {disable_blocking_for_seconds: 2.0f}}, count: 1, id: "minecraft:feather"}

function manosaba:weapon/main/summon/fireaxe/fireaxe1 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe2 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe3 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe4 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe5 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe6 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe7 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe8 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe9 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe10 with storage weapon:data save
function manosaba:weapon/main/summon/fireaxe/fireaxe11 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=fireaxe] add weaponCost4