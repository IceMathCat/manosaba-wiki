
tellraw @s [{"text":"*  当前有","color":"red"},{"text":"1","color":"green"},{"text":"个遗物","color":"red"}]

# 移速
attribute @s movement_speed base set 0.115
attribute @s minecraft:attack_speed base set 4
attribute @s armor_toughness base set 0

# 更新为当前值
scoreboard players operation @s accessories_numOld = @s accessories_num