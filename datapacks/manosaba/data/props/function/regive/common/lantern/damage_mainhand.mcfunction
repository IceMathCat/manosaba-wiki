execute store result score @s LanternTime run time query gametime
scoreboard players add @s LanternTime 20

execute store result score @s TempDamage run data get entity @s SelectedItem.components."minecraft:damage"
scoreboard players add @s TempDamage 1
execute store result storage manosaba:lantern damage int 1 run scoreboard players get @s TempDamage
execute unless score @s TempDamage matches 90 run return run function props:regive/common/lantern/on/give_mainhand with storage manosaba:lantern
item replace entity @s weapon.mainhand with minecraft:air
playsound minecraft:entity.item.break
