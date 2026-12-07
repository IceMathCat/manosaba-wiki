advancement revoke @s only props:sculpture
tag @s add sculpture
schedule function props:regive/common/sculpture/sculpture 1t

execute if items entity @s weapon.mainhand minecraft:bell[minecraft:item_model="manosaba:sculpture"] run return run \
    execute store result score @s Sculpture run data get entity @s SelectedItem.components."minecraft:damage"
execute if items entity @s weapon.offhand minecraft:bell[minecraft:item_model="manosaba:sculpture"] run return run \
    execute store result score @s Sculpture run data get entity @s equipment.offhand.components."minecraft:damage"
