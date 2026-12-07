#递归计数
$execute unless score @s apiProjectileCounter matches 0.. run scoreboard players set @s apiProjectileCounter $(entity_number)

#实体生成
$summon $(entity_type) ^ ^ ^ $(entity_nbt)

$execute as @n[type=$(entity_type)] unless score @s apiProjectileStatus matches 1.. run scoreboard players set @s apiProjectileStatus 1

#位移
$execute as @s anchored eyes positioned ^ ^ ^$(entity_initial_displacement) as @e[type=$(entity_type),scores={apiProjectileStatus=1}] run tp @s ~ ~ ~

#递归计数
scoreboard players remove @s apiProjectileCounter 1
execute if score @s apiProjectileCounter matches 0 run scoreboard players reset @s apiProjectileCounter

#递归
$execute if score @s apiProjectileCounter matches 1.. as @s run function api:projection/projectile_spawn {entity_type:$(entity_type),entity_initial_displacement:$(entity_initial_displacement),entity_nbt:$(entity_nbt),entity_number:$(entity_number)}




