data modify storage attack:data UUID set from entity @s UUID
function props_tiroaw:asks/common/attack_detect/search with storage attack:data
execute unless entity @p[tag=be_attacked] run return 0

execute store result score @s rotation run data get entity @s Rotation[0]
execute store result score @p[tag=be_attacked] rotation run data get entity @p[tag=be_attacked] Rotation[0]
scoreboard players operation @s rotation -= @p[tag=be_attacked] rotation

execute unless score @s rotation matches -45..45 run return run execute as @p[tag=be_attacked] run tag @s remove be_attacked