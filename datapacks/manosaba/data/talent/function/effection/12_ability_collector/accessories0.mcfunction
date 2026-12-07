# 提示玩家
tellraw @s [{"text":"*  当前有","color":"red"},{"text":"0","color":"green"},{"text":"个遗物","color":"red"}]

# 清除效果(白板)
attribute @s armor_toughness base set 0
attribute @s movement_speed base set 0.1
attribute @s minecraft:attack_speed base set 4


# 更新为当前值
scoreboard players operation @s accessories_numOld = @s accessories_num