execute store result score @s OrientalTime run time query gametime
scoreboard players add @s OrientalTime 20

execute store result score @s BookDamage run data get entity @s SelectedItem.components."minecraft:damage"
scoreboard players add @s BookDamage 1
execute store result storage manosaba:eastern_master damage int 1 run scoreboard players get @s BookDamage
execute unless score @s BookDamage matches 45 run return run function props_songbing:regive/common/master/on/give_mainhand with storage manosaba:eastern_master
item replace entity @s weapon.mainhand with minecraft:air
playsound minecraft:entity.item.break