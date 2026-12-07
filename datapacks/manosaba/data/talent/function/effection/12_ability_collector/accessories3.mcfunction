tellraw @s [{"text":"*  当前有","color":"red"},{"text":"3","color":"green"},{"text":"个遗物","color":"red"}]
# 攻速
attribute @s minecraft:attack_speed base set 5.2


# 更新为当前值
scoreboard players operation @s accessories_numOld = @s accessories_num