
data remove storage weapon:data save
data modify storage weapon:data save.trainsword set value {components: {"!minecraft:max_stack_size": {}, "minecraft:attribute_modifiers": [{amount: 3.5d, id: "manosaba:train_sword", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}, {amount: -2.4d, id: "manosaba:train_sword", operation: "add_value", slot: "mainhand", type: "minecraft:attack_speed"}], "minecraft:custom_data": {blunt: 1b}, "minecraft:custom_name": {bold: 1b, color: "blue", italic: 0b, text: "练习木剑"}, "minecraft:item_model": "manosaba:wooden_sword", "minecraft:item_name": "weapon", "minecraft:lore": [{color: "#40436B", text: "钝拙近战"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "4.5"}, {color: "#FF2E2E", italic: 0b, text: " 🗡"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "1.6"}, {color: "#FFD438", italic: 0b, text: " ⌚"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "3.0"}, {bold: 1b, color: "#90ECFE", italic: 0b, text: " 📏"}], text: ""}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "也许是曾经某位练习剑术的前辈留下的木剑，即使蒙尘也无法掩盖其漂亮的纹理。"}], text: ""}], "minecraft:max_damage": 7, "minecraft:tooltip_display": {hidden_components: ["minecraft:attribute_modifiers"]}, "minecraft:weapon": {disable_blocking_for_seconds: 2.0f}}, count: 1, id: "minecraft:copper_sword"}
 
function manosaba:weapon/main/summon/trainsword/trainsword1 with storage weapon:data save
function manosaba:weapon/main/summon/trainsword/trainsword2 with storage weapon:data save
function manosaba:weapon/main/summon/trainsword/trainsword3 with storage weapon:data save
function manosaba:weapon/main/summon/trainsword/trainsword4 with storage weapon:data save
function manosaba:weapon/main/summon/trainsword/trainsword5 with storage weapon:data save
function manosaba:weapon/main/summon/trainsword/trainsword6 with storage weapon:data save
function manosaba:weapon/main/summon/trainsword/trainsword7 with storage weapon:data save
function manosaba:weapon/main/summon/trainsword/trainsword8 with storage weapon:data save
function manosaba:weapon/main/summon/trainsword/trainsword9 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=trainsword] add weaponCost3