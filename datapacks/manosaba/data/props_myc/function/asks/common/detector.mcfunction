#revoke
advancement revoke @s only props_myc:detector

#damage check
#main
execute as @s if items entity @s weapon.mainhand minecraft:ghast_tear[item_model="manosaba:detector",damage=8] run return fail
#off
execute as @s if items entity @s weapon.offhand minecraft:ghast_tear[item_model="manosaba:detector",damage=8] run return fail

#temp tag (+)
tag @s add detector_used

#testfor player infront
execute as @s at @s positioned ^ ^ ^1.5 as @p[scores={ready=1,dead=0},tag=!detector_used,distance=..1.5] run function props_myc:effection/common/detector/detector_check

#temptag (-)
tag @s remove detector_used

#damage
execute as @s if items entity @s weapon.mainhand minecraft:ghast_tear[item_model="manosaba:detector"] at @s positioned ^ ^ ^1.5 if entity @p[scores={ready=1,dead=0},tag=!detector_used,distance=..1.5] run return run function props_myc:effection/common/detector/damage_effect_main
execute as @s if items entity @s weapon.offhand minecraft:ghast_tear[item_model="manosaba:detector"] at @s positioned ^ ^ ^1.5 if entity @p[scores={ready=1,dead=0},tag=!detector_used,distance=..1.5] run return run function props_myc:effection/common/detector/damage_effect_off

#store
execute if items entity @s weapon.mainhand minecraft:ghast_tear[item_model="manosaba:detector"] store result score @s detectorDamage run data get entity @s SelectedItem.components."minecraft:damage"
#store
execute if items entity @s weapon.offhand minecraft:ghast_tear[item_model="manosaba:detector"] store result score @s detectorDamage run data get entity @s equipment.offhand.components."minecraft:damage"

execute if items entity @s weapon.mainhand ghast_tear[item_model="manosaba:detector"] run tag @s add detector_failed_main
execute if items entity @s weapon.offhand ghast_tear[item_model="manosaba:detector"] run tag @s add detector_failed_off

#regive
schedule function props_myc:regive/common/detector/detector_failed_regive 2t replace