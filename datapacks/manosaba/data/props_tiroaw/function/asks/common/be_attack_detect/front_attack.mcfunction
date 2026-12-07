data modify storage attack:data UUID set from entity @s last_hurt_by_player
function props_tiroaw:asks/common/be_attack_detect/search with storage attack:data
execute unless entity @p[tag=attack_from] run return fail

execute store result score @s rotation run data get entity @s Rotation[0]
execute store result score @p[tag=attack_from] rotation run data get entity @p[tag=attack_from] Rotation[0]
scoreboard players operation @s rotation -= @p[tag=attack_from] rotation

execute if score @s rotation matches -120..120 run return run execute as @p[tag=attack_from] run tag @s remove attack_from