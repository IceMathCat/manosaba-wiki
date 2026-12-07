advancement revoke @s only minigames:g6/crossbow/m1014
execute unless score @s g6mainhandCD matches 1.. run function api:projection/projection_core {entity_type:arrow,entity_nbt:{damage:2.6,Tags:["g6_arrow"]},entity_initial_velocity:0.003,entity_initial_displacement:0.5,entity_number:8,regular_dispersion:80}
execute unless score @s g6mainhandCD matches 1.. run rotate @s ~ ~-3.5
execute unless score @s g6mainhandCD matches 1.. run item modify entity @s weapon.mainhand minigames:g6/arrow_decrease

execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:block.note_block.snare player @a ~ ~ ~ 6 0.7
execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 6 0.6
execute unless score @s g6mainhandCD matches 1.. run playsound minecraft:entity.generic.explode player @a ~ ~ ~ 6 2



execute unless score @s g6mainhandCD matches 1.. run scoreboard players add @s g6mainhandCD 9
