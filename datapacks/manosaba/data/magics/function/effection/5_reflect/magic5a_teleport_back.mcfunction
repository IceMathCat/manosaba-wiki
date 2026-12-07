execute at @s positioned ~22 ~26 ~10072 unless block ~ ~ ~ air run title @s title {"text":"地图对应位置不是空气","color":"yellow","bold":true}
execute at @s positioned ~22 ~26 ~10072 unless block ~ ~ ~ air run title @s subtitle {"text":"请尽快调换位置，否则将受到伤害","color":"red"}
execute at @s positioned ~22 ~26 ~10072 unless block ~ ~ ~ air run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1 0 1
execute at @s positioned ~22 ~26 ~10072 unless block ~ ~ ~ air run damage @s[tag=reflect5_teleport_back_warning] 2 starve
execute at @s positioned ~22 ~26 ~10072 unless block ~ ~ ~ air if entity @s[tag=reflect5_teleport_back_warning] run function props_tiroaw:api/health_operation/data_get {"data":-1}
execute at @s positioned ~22 ~26 ~10072 unless block ~ ~ ~ air run tag @s add reflect5_teleport_back_warning
execute at @s positioned ~22 ~26 ~10072 unless block ~ ~ ~ air run scoreboard players add @s reflect5_time 40

execute at @s positioned ~22 ~26 ~10072 if block ~ ~ ~ air run tag @s remove reflect5_teleport_back_warning
execute at @s positioned ~22 ~26 ~10072 if block ~ ~ ~ air run particle minecraft:end_rod ~ ~1 ~ 0.3 0.8 0.3 0.0005 50 normal
execute at @s positioned ~22 ~26 ~10072 if block ~ ~ ~ air run playsound minecraft:block.bell.resonate player @a[distance=0..8] ~ ~ ~ 1 1
execute at @s positioned ~22 ~26 ~10072 if block ~ ~ ~ air run playsound minecraft:block.respawn_anchor.set_spawn player @a[distance=0..8] ~ ~ ~ 1 0
execute at @s positioned ~22 ~26 ~10072 if block ~ ~ ~ air if entity @s[scores={magic2=1}] run effect give @s minecraft:invisibility 3 0 true
execute at @s positioned ~22 ~26 ~10072 if block ~ ~ ~ air if entity @s[scores={magic2=1}] run effect give @s minecraft:speed 3 0 true
execute at @s positioned ~22 ~26 ~10072 if block ~ ~ ~ air if entity @s[scores={magic2=1}] run effect give @s minecraft:strength 3 0 true
execute at @s positioned ~22 ~26 ~10072 if block ~ ~ ~ air run tp @s ~ ~ ~