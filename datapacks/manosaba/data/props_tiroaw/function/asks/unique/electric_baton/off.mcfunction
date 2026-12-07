advancement revoke @s only props_tiroaw:electric_baton_off

schedule function props_tiroaw:regive/unique/electric_baton/off/detect 1t

execute if items entity @s weapon.mainhand oxidized_copper_bulb store result score @s power_point run data get entity @s SelectedItem.components."minecraft:damage"
execute if items entity @s weapon.mainhand oxidized_copper_bulb run return run tag @s add baton_main_off

execute if items entity @s weapon.offhand oxidized_copper_bulb store result score @s power_point run data get entity @s equipment.offhand.components."minecraft:damage"
execute if items entity @s weapon.offhand oxidized_copper_bulb run return run tag @s add baton_off_off