#递归计数
$execute unless score @s apiCrystalCounter matches 0.. run scoreboard players set @s apiCrystalCounter $(crystal_number)

#实体生成
$summon end_crystal ^$(unit_vector_x) ^$(unit_vector_y) ^$(unit_vector_z) {Tags:["apiCrystal"]}

#引爆
execute as @n[type=end_crystal,tag=apiCrystal,distance=0..12] run damage @s 1 minecraft:player_attack

#递归计数
scoreboard players remove @s apiCrystalCounter 1
execute if score @s apiCrystalCounter matches 0 run scoreboard players reset @s apiCrystalCounter

#递归
$execute if score @s apiCrystalCounter matches 1.. as @s run function api:explosion_motion/local_end_crystal_spawn {unit_vector_x:$(unit_vector_x),unit_vector_y:$(unit_vector_y),unit_vector_z:$(unit_vector_z),crystal_number:$(crystal_number)}




