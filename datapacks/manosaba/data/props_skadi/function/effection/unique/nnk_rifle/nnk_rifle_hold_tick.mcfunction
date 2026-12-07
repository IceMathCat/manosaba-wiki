execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:player",input:{forward:0b,backward:0b,left:0b,right:0b,jump:0b,sneak:1b}}}} run attribute @s movement_speed modifier add nnk_rifle_gunhold -1 add_multiplied_total
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:player",input:{forward:0b,backward:0b,left:0b,right:0b,jump:0b,sneak:1b}}}} run attribute @s jump_strength modifier add nnk_rifle_gunhold -1 add_multiplied_total

execute unless predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:player",input:{forward:0b,backward:0b,left:0b,right:0b,jump:0b,sneak:1b}}}} run attribute @s movement_speed modifier remove nnk_rifle_gunhold
execute unless predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:player",input:{forward:0b,backward:0b,left:0b,right:0b,jump:0b,sneak:1b}}}} run attribute @s jump_strength modifier remove nnk_rifle_gunhold

title @s times 0 2 2
title @s title ""
execute if score @s nnkRifleMagazine matches 6 run title @s subtitle [{"text":"🔫 🔫 🔫 🔫 🔫 🔫","color":"#1f1e33"},{"text":"","color":"dark_gray"}]
execute if score @s nnkRifleMagazine matches 5 run title @s subtitle [{"text":"🔫 🔫 🔫 🔫 🔫 ","color":"#1f1e33"},{"text":"🔫","color":"dark_gray"}]
execute if score @s nnkRifleMagazine matches 4 run title @s subtitle [{"text":"🔫 🔫 🔫 🔫 ","color":"#1f1e33"},{"text":"🔫 🔫","color":"dark_gray"}]
execute if score @s nnkRifleMagazine matches 3 run title @s subtitle [{"text":"🔫 🔫 🔫 ","color":"#1f1e33"},{"text":"🔫 🔫 🔫","color":"dark_gray"}]
execute if score @s nnkRifleMagazine matches 2 run title @s subtitle [{"text":"🔫 🔫 ","color":"#1f1e33"},{"text":"🔫 🔫 🔫 🔫","color":"dark_gray"}]
execute if score @s nnkRifleMagazine matches 1 run title @s subtitle [{"text":"🔫 ","color":"#1f1e33"},{"text":"🔫 🔫 🔫 🔫 🔫","color":"dark_gray"}]
execute if score @s nnkRifleMagazine matches 0 run title @s subtitle [{"text":"","color":"#1f1e33"},{"text":"🔫 🔫 🔫 🔫 🔫 🔫","color":"dark_gray"}]

execute unless score @s nnkRifleMagazine matches 0..6 run title @s subtitle [{"text":"🔫 🔫 🔫 🔫 🔫 🔫","color":"#1f1e33"},{"text":"","color":"dark_gray"}]
