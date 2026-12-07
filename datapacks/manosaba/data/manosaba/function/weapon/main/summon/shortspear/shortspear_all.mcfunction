
data remove storage weapon:data save
data modify storage weapon:data save.shortspear set value {components: {"minecraft:attribute_modifiers": [{amount: 3.0d, id: "props:base_attack_damage", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}, {amount: -1.0d, id: "props:base_attack_range", operation: "add_value", slot: "mainhand", type: "minecraft:entity_interaction_range"}], "minecraft:custom_data": {sharp: 1b}, "minecraft:custom_name": {bold: 1b, color: "blue", italic: 0b, text: "简易短矛"}, "minecraft:damage": 0, "minecraft:item_model": "manosaba:simple_short_spear", "minecraft:lore": [{color: "#FF301A", text: "锐利近战"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "4.0"}, {color: "#FF2E2E", italic: 0b, text: " 🗡"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "green", italic: 0b, text: "4.0"}, {color: "#FFD438", italic: 0b, text: " ⌚"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "red", italic: 0b, text: "2.0"}, {bold: 1b, color: "#90ECFE", italic: 0b, text: " 📏"}], text: ""}, {bold: 1b, color: "gold", italic: 0b, text: "从背后发动攻击时造成16点伤害"}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "一节断裂的栅栏，尖端尚且锋利。"}], text: ""}, {extra: [{color: "yellow", italic: 0b, text: "     "}, {color: "light_purple", text: "它也许只能伤害信任你的人..."}], text: ""}], "minecraft:max_damage": 7, "minecraft:max_stack_size": 1, "minecraft:tooltip_display": {hidden_components: ["minecraft:attribute_modifiers"]}, "minecraft:weapon": {}}, count: 1, id: "minecraft:breeze_rod"}

function manosaba:weapon/main/summon/shortspear/shortspear1 with storage weapon:data save
function manosaba:weapon/main/summon/shortspear/shortspear2 with storage weapon:data save
function manosaba:weapon/main/summon/shortspear/shortspear3 with storage weapon:data save
function manosaba:weapon/main/summon/shortspear/shortspear4 with storage weapon:data save
function manosaba:weapon/main/summon/shortspear/shortspear5 with storage weapon:data save
function manosaba:weapon/main/summon/shortspear/shortspear6 with storage weapon:data save
function manosaba:weapon/main/summon/shortspear/shortspear7 with storage weapon:data save
function manosaba:weapon/main/summon/shortspear/shortspear8 with storage weapon:data save
function manosaba:weapon/main/summon/shortspear/shortspear9 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=shortspear] add weaponCost3