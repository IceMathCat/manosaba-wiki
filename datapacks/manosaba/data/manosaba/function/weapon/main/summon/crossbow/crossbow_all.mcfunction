
data remove storage weapon:data save
data modify storage weapon:data save.crossbow set value {components: {"minecraft:custom_name": {bold: 1b, color: "gold", italic: 0b, text: "弩枪"}, "minecraft:item_name": "weapon", "minecraft:lore": [{color: "#1AD1FF", text: "远程"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "13.0"}, {color: "green", italic: 0b, text: " 🏹"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "5.0s"}, {color: "#FFD438", italic: 0b, text: " ⌚"}], text: ""}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "会客厅墙上悬挂的弩，保存完好，击发功能正常。"}], text: ""}, {extra: [{color: "yellow", italic: 0b, text: "     "}, {color: "gray", italic: 0b, text: "英文名叫crossbow，所以又叫十字弓。"}], text: ""}], "minecraft:max_damage": 5, "minecraft:tooltip_display": {hidden_components: ["minecraft:charged_projectiles"]}, "minecraft:use_cooldown": {seconds: 5.0f}}, count: 1, id: "minecraft:crossbow"}

function manosaba:weapon/main/summon/crossbow/crossbow1 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=crossbow] add weaponCost5