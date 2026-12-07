advancement revoke @s only minigames:g6/crossbow/uzi
execute unless score @s g6mainhandCD matches 1.. run function api:projection/projection_core {entity_type:arrow,entity_nbt:{damage:6,Tags:["g6_arrow"]},entity_initial_velocity:0.004,entity_initial_displacement:0.5,entity_number:1,regular_dispersion:30}
execute unless score @s g6mainhandCD matches 1.. run rotate @s ~0.1 ~-0.5
execute unless score @s g6mainhandCD matches 1.. run item modify entity @s weapon.mainhand minigames:g6/arrow_decrease

execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:block.note_block.snare player @a ~ ~ ~ 6 1.7
execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 6 0.7
execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:block.note_block.hat player @a ~ ~ ~ 6 2



execute unless score @s g6mainhandCD matches 1.. run scoreboard players add @s g6mainhandCD 2
