advancement revoke @s only props_tiroaw:tp
function props_tiroaw:give/unique/tp_cnchor/empty_tp_anchor

execute if score manosaba:data judge_start matches 1 run return run tellraw @s {"text":"一股特殊的魔力将你拉回了审判庭",color:"yellow"}

execute if items entity @s weapon.mainhand minecraft:respawn_anchor run data modify storage manosaba:tp_anchor num set from entity @s SelectedItem.components."minecraft:max_damage"
execute unless items entity @s weapon.mainhand minecraft:respawn_anchor run data modify storage manosaba:tp_anchor num set from entity @s equipment.offhand.components."minecraft:max_damage"
function props_tiroaw:effection/tp_anchor/tp_finish with storage manosaba:tp_anchor


