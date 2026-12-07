execute store result score @s OrientalTime run time query gametime
scoreboard players add @s OrientalTime 20

execute store result score @s BookDamage run data get entity @s equipment.offhand.components."minecraft:damage"
scoreboard players add @s BookDamage 1
execute store result storage manosaba:eastern_master damage int 1 run scoreboard players get @s BookDamage
execute unless score @s BookDamage matches 45 run return run function props_songbing:regive/common/master/on/give_offhand with storage manosaba:eastern_master
playsound minecraft:entity.item.break
item replace entity @s weapon.offhand with minecraft:air