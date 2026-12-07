#生成随机数
random value 1..100
execute store result score @s gourmet_decrease run random value 1..100

#重置buff层数
execute as @a if score @s TalentSort matches 5 if score @s gourmet_decrease matches 1..33 run attribute @s minecraft:attack_speed base set 4
execute as @a if score @s TalentSort matches 5 if score @s gourmet_decrease matches 34..66 run attribute @s minecraft:movement_speed base set 0.1
execute as @a if score @s TalentSort matches 5 if score @s gourmet_decrease matches 67..100 run attribute @s minecraft:entity_interaction_range base set 3

execute as @a if score @s TalentSort matches 5 if score @s gourmet_decrease matches 1..33 run tellraw @s [{"text":"*  攻速恢复了...","color":"red"}]
execute as @a if score @s TalentSort matches 5 if score @s gourmet_decrease matches 34..66 run tellraw @s [{"text":"*  移速恢复了...","color":"red"}]
execute as @a if score @s TalentSort matches 5 if score @s gourmet_decrease matches 67..100 run tellraw @s [{"text":"*  攻击距离恢复了...","color":"red"}]

execute as @a if score @s TalentSort matches 5 if score @s gourmet_decrease matches 1..33 run scoreboard players set @s gourmet_attack 0
execute as @a if score @s TalentSort matches 5 if score @s gourmet_decrease matches 34..66 run scoreboard players set @s gourmet_speed 0
execute as @a if score @s TalentSort matches 5 if score @s gourmet_decrease matches 67..100 run scoreboard players set @s gourmet_range 0
