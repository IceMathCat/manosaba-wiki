#storage
execute store result storage props_myc:data detector.damage int 1.0 run scoreboard players get @s detectorDamage
#macro
execute if entity @s[tag=detector_used_main] run function props_myc:regive/common/detector/regives/used_main with storage props_myc:data detector
execute if entity @s[tag=detector_used_off] run function props_myc:regive/common/detector/regives/used_off with storage props_myc:data detector

#schedule tag -
tag @s remove detector_used_main
tag @s remove detector_used_off