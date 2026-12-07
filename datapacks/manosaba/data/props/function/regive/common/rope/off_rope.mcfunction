execute store result score @s RopeDamage run data get entity @s equipment.offhand.components."minecraft:damage"
scoreboard players add @s RopeDamage 1
item replace entity @s weapon.offhand with minecraft:air
execute if score @s RopeDamage matches 8.. run return run playsound minecraft:item.lead.break
execute store result storage props:ropedamage damage int 1 run scoreboard players get @s RopeDamage
function props:regive/common/rope/give_off_rope with storage props:ropedamage
