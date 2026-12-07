
tellraw @s [{"text":"*  当前有","color":"red"},{"text":"2","color":"green"},{"text":"个遗物","color":"red"}]

# 抗性
attribute @s armor_toughness base set 5
attribute @s minecraft:attack_speed base set 4

# 更新为当前值
scoreboard players operation @s accessories_numOld = @s accessories_num