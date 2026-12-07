advancement revoke @s only minigames:g6/crossbow/ak47
execute unless score @s g6mainhandCD matches 1.. run function api:projection/projection_core {entity_type:arrow,entity_nbt:{damage:5.5,Tags:["g6_arrow"]},entity_initial_velocity:0.007,entity_initial_displacement:0.5,entity_number:1,regular_dispersion:25}
execute unless score @s g6mainhandCD matches 1.. run rotate @s ~0.2 ~-2
execute unless score @s g6mainhandCD matches 1.. run item modify entity @s weapon.mainhand minigames:g6/arrow_decrease

execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:block.note_block.snare player @a ~ ~ ~ 6 0
execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 6 0.7
execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:block.netherite_block.break player @a ~ ~ ~ 6 0



execute unless score @s g6mainhandCD matches 1.. run scoreboard players add @s g6mainhandCD 2
