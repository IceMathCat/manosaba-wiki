
data remove storage weapon:data save
data modify storage weapon:data save.revolver set value {components: {"minecraft:consumable": {animation: "bow", consume_seconds: 0.0f, has_consume_particles: 0b, sound: "minecraft:intentionally_empty"}, "minecraft:custom_name": {bold: 1b, color: "gold", italic: 0b, text: "真正的手枪"}, "minecraft:damage": 3, "minecraft:item_model": "manosaba:revolver", "minecraft:item_name": "weapon", "minecraft:lore": [{color: "#1AD1FF", text: "独特远程"}, {extra: [{bold: 1b, color: "white", italic: 0b, text: "16.0"}, {color: "green", italic: 0b, text: " 🏹"}, {color: "gray", italic: 0b, text: " | "}, {bold: 1b, color: "white", italic: 0b, text: "0.5s"}, {color: "#FFD438", italic: 0b, text: " ⌚"}], text: ""}, "", {extra: [{color: "yellow", italic: 0b, text: "⊱  "}, {color: "gray", italic: 0b, text: "一把很有分量的手枪,击发功能正常。"}], text: ""}], "minecraft:max_damage": 6, "minecraft:max_stack_size": 1, "minecraft:use_cooldown": {cooldown_group: "manosaba:revolver", seconds: 0.5f}}, count: 1, id: "minecraft:iron_ingot"}
function manosaba:weapon/main/summon/revolver/revolver1 with storage weapon:data save
function manosaba:weapon/main/summon/revolver/revolver2 with storage weapon:data save
function manosaba:weapon/main/summon/revolver/revolver3 with storage weapon:data save
function manosaba:weapon/main/summon/revolver/revolver4 with storage weapon:data save
function manosaba:weapon/main/summon/revolver/revolver5 with storage weapon:data save
function manosaba:weapon/main/summon/revolver/revolver6 with storage weapon:data save
function manosaba:weapon/main/summon/revolver/revolver7 with storage weapon:data save

#particle tag add
tag @e[type=item_display,tag=revolver] add weaponCost5