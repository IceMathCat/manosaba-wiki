
data remove storage weapon:data save
data modify storage weapon:data save.burnstick set value {components: {"minecraft:attribute_modifiers": [{amount: 1.0d, id: "props:base_attack_damage", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}, {amount: -2.4d, id: "props:base_attack_speed", operation: "add_value", slot: "mainhand", type: "minecraft:attack_speed"}], "minecraft:custom_data": {additional_damage: 1}, "minecraft:custom_name": {bold: 1b, color: "blue", italic: 0b, text: "烧火棍"}, "minecraft:damage": 0, "minecraft:item_model": "manosaba:burn_stick", "minecraft:lore": [{color: "#40436B", text: "钝拙近战"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "2.0"}, {color: "#FF2E2E", italic: 0b, text: " 🗡"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "1.6"}, {color: "#FFD438", italic: 0b, text: " ⌚"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "3.0"}, {bold: 1b, color: "#90ECFE", italic: 0b, text: " 📏"}], text: ""}, {bold: 1b, color: "gold", italic: 0b, text: "造成火焰伤害"}, {extra: [{color: "gray", italic: 0b, text: "⊱  "}, {color: "dark_gray", italic: 0b, text: "[灼伤]：每次受伤都会额外附加伤害"}], text: ""}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "其一端在炉火中烧至红热，宛若朝阳。"}], text: ""}, {extra: [{color: "yellow", italic: 0b, text: "     "}, {color: "light_purple", text: "很遗憾，它并不能用来止血..."}], text: ""}], "minecraft:max_damage": 12, "minecraft:max_stack_size": 1, "minecraft:tooltip_display": {hidden_components: ["minecraft:attribute_modifiers"]}, "minecraft:weapon": {}}, count: 1, id: "minecraft:blaze_rod"}
function manosaba:weapon/main/summon/burnstick/burnstick1 with storage weapon:data save
function manosaba:weapon/main/summon/burnstick/burnstick2 with storage weapon:data save
function manosaba:weapon/main/summon/burnstick/burnstick3 with storage weapon:data save
function manosaba:weapon/main/summon/burnstick/burnstick4 with storage weapon:data save
function manosaba:weapon/main/summon/burnstick/burnstick5 with storage weapon:data save
function manosaba:weapon/main/summon/burnstick/burnstick6 with storage weapon:data save
function manosaba:weapon/main/summon/burnstick/burnstick7 with storage weapon:data save
function manosaba:weapon/main/summon/burnstick/burnstick8 with storage weapon:data save
function manosaba:weapon/main/summon/burnstick/burnstick9 with storage weapon:data save
function manosaba:weapon/main/summon/burnstick/burnstick10 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=burnstick] add weaponCost3