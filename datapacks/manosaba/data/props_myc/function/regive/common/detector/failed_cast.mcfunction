
#fetch damage value
execute store result storage props_myc:data detector.failed_damage int 1.0 run scoreboard players get @s detectorDamage

#macro
execute if entity @s[tag=detector_failed_main] run function props_myc:regive/common/detector/regives/failed_main with storage props_myc:data detector
execute if entity @s[tag=detector_failed_off] run function props_myc:regive/common/detector/regives/failed_off with storage props_myc:data detector