advancement revoke @s only talent:9_ability_pharmacy/check

execute if entity @s[tag=pharmacy_checked] run return run tag @s remove pharmacy_checked
tag @s add pharmacy_checked

execute if items entity @s weapon.offhand minecraft:iron_ingot[custom_data~{potion:1}] run return run tellraw @s {"text":"该药物可致人瞬间死亡",color:"#800080"}

execute if items entity @s weapon.offhand minecraft:iron_ingot[custom_data~{potion:2}] run return run tellraw @s {"text":"该药物可快速恢复生命",color:"#800080"}

execute if items entity @s weapon.offhand minecraft:iron_ingot[custom_data~{potion:3}] run return run tellraw @s {"text":"该药物可致人呕吐反胃",color:"#800080"}

execute if items entity @s weapon.offhand minecraft:iron_ingot[custom_data~{potion:4}] run return run tellraw @s {"text":"该药物可令人隐身",color:"#800080"}

execute if items entity @s weapon.offhand minecraft:iron_ingot[custom_data~{potion:5}] run return run tellraw @s {"text":"该药物可令人失明",color:"#800080"}

execute if items entity @s weapon.offhand minecraft:iron_ingot[custom_data~{potion:6}] run return run tellraw @s {"text":"该药物可令人中毒",color:"#800080"}

execute if items entity @s weapon.offhand minecraft:iron_ingot[custom_data~{potion:7}] run return run tellraw @s {"text":"该药物可提升生命上限",color:"#800080"}

execute if items entity @s weapon.offhand minecraft:iron_ingot[custom_data~{potion:8}] run return run tellraw @s {"text":"该药物可令人产生饱腹感",color:"#800080"}

