
#store
execute store result score @s detectorDamage run data get entity @s SelectedItem.components."minecraft:damage"

#damage+
scoreboard players add @s detectorDamage 1

#store
execute store result storage props_myc:data detector.damage int 1.0 run scoreboard players get @s detectorDamage

#schedule tag +
tag @s add detector_used_main

#schedule
schedule function props_myc:regive/common/detector/detector_regive 2t replace