tellraw @s [{"text":"*  当前有","color":"red"},{"text":"4","color":"green"},{"text":"个遗物","color":"red"}]

# 彩蛋
tellraw @s {"text":"你真的做到了，但是给不了你更多了...","color":"red"}

# 更新为当前值
scoreboard players operation @s accessories_numOld = @s accessories_num