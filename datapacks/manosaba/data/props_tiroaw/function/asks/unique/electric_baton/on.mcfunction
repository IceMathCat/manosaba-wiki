advancement revoke @s only props_tiroaw:electric_baton_on

schedule function props_tiroaw:regive/unique/electric_baton/on/detect 1t

execute if items entity @s weapon.mainhand copper_bulb store result score @s power_point run data get entity @s SelectedItem.components."minecraft:damage"
execute if items entity @s weapon.mainhand copper_bulb run return run tag @s add baton_main_on

execute if items entity @s weapon.offhand copper_bulb store result score @s power_point run data get entity @s equipment.offhand.components."minecraft:damage"
execute if items entity @s weapon.offhand copper_bulb run return run tag @s add baton_off_on