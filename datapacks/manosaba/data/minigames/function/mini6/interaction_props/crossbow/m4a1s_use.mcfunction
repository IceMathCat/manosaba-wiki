advancement revoke @s only minigames:g6/crossbow/m4a1s
execute unless score @s g6mainhandCD matches 1.. run function api:projection/projection_core {entity_type:arrow,entity_nbt:{damage:4.0,Tags:["g6_arrow"]},entity_initial_velocity:0.008,entity_initial_displacement:0.5,entity_number:1,regular_dispersion:10}
execute unless score @s g6mainhandCD matches 1.. run rotate @s ~ ~-1
execute unless score @s g6mainhandCD matches 1.. run item modify entity @s weapon.mainhand minigames:g6/arrow_decrease

execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:block.note_block.snare player @a ~ ~ ~ 0.6 1.7
execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 0.6 1.5
execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:block.note_block.hat player @a ~ ~ ~ 0.6 1



execute unless score @s g6mainhandCD matches 1.. run scoreboard players add @s g6mainhandCD 2
