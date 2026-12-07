execute store result score @s RGammo run data get entity @s equipment.offhand.components."minecraft:damage"

execute if score @s RGammo matches ..0 run tellraw @s {text:"弹容量已满，无法装填",color:red,bold:true}
execute if score @s RGammo matches ..0 run return run function props_myc:give/common/gold/357magnum/357magnum

execute store result storage props_myc:data damage int 1 run scoreboard players remove @s RGammo 1
function props_myc:regive/unique/realgun/offhand with storage props_myc:data

#sound
execute as @s at @s run playsound block.piston.contract ambient @a ~ ~ ~ 0.5 2

return 1
