execute if items entity @s weapon.mainhand minecraft:bell[custom_name={"text":"塔罗牌","color":"gold","bold":true,"italic":false}] run return run \
execute store result score @s TarotDamage run data get entity @s SelectedItem.components."minecraft:damage"

execute if items entity @s weapon.offhand minecraft:bell[custom_name={"text":"塔罗牌","color":"gold","bold":true,"italic":false}] run return run \
execute store result score @s TarotDamage run data get entity @s equipment.offhand.components."minecraft:damage"

return fail
