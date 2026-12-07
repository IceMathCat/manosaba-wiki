
#temp tag (+)
tag @s add detector_selected

#空槽位检测
#reset
scoreboard players set @s unemptySlotCount 0
#add
execute if items entity @s hotbar.0 * run scoreboard players add @s unemptySlotCount 1
execute if items entity @s hotbar.1 * run scoreboard players add @s unemptySlotCount 1
execute if items entity @s hotbar.2 * run scoreboard players add @s unemptySlotCount 1
execute if items entity @s hotbar.3 * run scoreboard players add @s unemptySlotCount 1
execute if items entity @s weapon.offhand * run scoreboard players add @s unemptySlotCount 1
execute if items entity @s player.cursor * run scoreboard players add @s unemptySlotCount 1

#repo get num
execute store result storage props_myc:data detector.num int 1 run scoreboard players get @s num
#getname
execute run function props_myc:effection/common/detector/name_get with storage props_myc:data detector
#repo
execute if score @s unemptySlotCount matches 0 as @s at @s run function props_myc:effection/common/detector/report_empty with storage props_myc:data detector
execute if score @s unemptySlotCount matches 1.. as @s at @s run function props_myc:effection/common/detector/report with storage props_myc:data detector

#sound
playsound item.armor.equip_leather ambient @a ~ ~ ~ 1 0.75

#ring
function props_myc:effection/common/detector/ringing

#temp tag (-)
tag @s remove detector_selected