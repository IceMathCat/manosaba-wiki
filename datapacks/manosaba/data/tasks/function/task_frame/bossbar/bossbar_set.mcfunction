$scoreboard players set #task:frame bossbar_storage $(total)
execute store result storage task:bossbar total int 1 run scoreboard players get #task:frame bossbar_storage

scoreboard players set #task:frame bossbar_compute 3
scoreboard players operation #task:frame bossbar_storage /= #task:frame bossbar_compute
execute store result storage task:bossbar stage3_start int 1 run scoreboard players get #task:frame bossbar_storage

scoreboard players add #task:frame bossbar_storage 1
execute store result storage task:bossbar stage2_end int 1 run scoreboard players get #task:frame bossbar_storage

scoreboard players remove #task:frame bossbar_storage 1
scoreboard players set #task:frame bossbar_compute 2
scoreboard players operation #task:frame bossbar_storage *= #task:frame bossbar_compute
execute store result storage task:bossbar stage2_start int 1 run scoreboard players get #task:frame bossbar_storage

scoreboard players add #task:frame bossbar_storage 1
execute store result storage task:bossbar stage1_end int 1 run scoreboard players get #task:frame bossbar_storage